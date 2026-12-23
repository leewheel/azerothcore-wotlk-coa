#include "WorldMcpRuntime.h"
#include "WorldMcpServer.h"
#include "Config.h"
#include "Log.h"
#include "World.h"
#include "WorldScript.h"

#include <algorithm>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <deque>
#include <fstream>
#include <future>
#include <memory>
#include <mutex>
#include <string>
#include <utility>
#include <vector>

// By leewheel 2026-12-23 worldserver MCP：模块运行期（配置、世界线程任务队列、控制台命令桥）与生命周期脚本
// End By leewheel
namespace
{
    constexpr char const* LogCat = "module.worldmcp";

    std::mutex g_settingsMutex;
    WorldMcp::Settings g_settings;

    std::atomic<bool> g_stopping{ false };
    std::atomic<uint16_t> g_boundPort{ 0 };
    std::atomic<uint64_t> g_pendingTasks{ 0 };
    std::chrono::steady_clock::time_point g_startedAt = std::chrono::steady_clock::now();

    std::unique_ptr<WorldMcp::HttpServer> g_server;

    // 世界线程任务节点
    struct WorldTask
    {
        std::function<void()> fn;
        std::mutex mutex;
        std::condition_variable cv;
        bool done = false;
        std::string failure;
    };

    std::mutex g_taskMutex;
    std::deque<std::shared_ptr<WorldTask>> g_tasks;

    // 把待执行任务取到局部容器（世界线程调用）
    std::deque<std::shared_ptr<WorldTask>> TakePendingTasks()
    {
        std::deque<std::shared_ptr<WorldTask>> pending;
        {
            std::lock_guard<std::mutex> lock(g_taskMutex);
            if (g_tasks.empty())
                return pending;
            pending.swap(g_tasks);
            g_pendingTasks.store(0);
        }
        return pending;
    }

    void DrainWorldTasks()
    {
        if (g_pendingTasks.load() == 0)
            return;

        auto pending = TakePendingTasks();
        for (auto& task : pending)
        {
            std::string failure;
            try
            {
                if (task->fn)
                    task->fn();
            }
            catch (std::exception const& e)
            {
                failure = std::string("世界线程任务异常：") + e.what();
            }
            catch (...)
            {
                failure = "世界线程任务出现未知异常";
            }
            {
                std::lock_guard<std::mutex> lock(task->mutex);
                task->failure = std::move(failure);
                task->done = true;
            }
            task->cv.notify_all();
        }
    }

    // 收集控制台命令输出：与 SOAPCommand 相同的回调模式
    class CliCapture
    {
    public:
        void Append(std::string_view text)
        {
            _output.append(text.data(), text.size());
        }

        void Finish(bool success)
        {
            _success = success;
            _promise.set_value();
        }

        static void Print(void* arg, std::string_view text)
        {
            static_cast<CliCapture*>(arg)->Append(text);
        }

        static void Finished(void* arg, bool success)
        {
            static_cast<CliCapture*>(arg)->Finish(success);
        }

        std::string Output() const { return _output; }
        bool Success() const { return _success; }
        std::future<void> Future() { return _promise.get_future(); }

    private:
        std::string _output;
        bool _success = false;
        std::promise<void> _promise;
    };

    WorldMcp::Settings ReadSettings()
    {
        WorldMcp::Settings s;
        s.enabled = sConfigMgr->GetOption<bool>("WorldMcp.Enable", true);
        s.bindAddress = sConfigMgr->GetOption<std::string>("WorldMcp.BindAddress", "127.0.0.1");
        int32 port = sConfigMgr->GetOption<int32>("WorldMcp.Port", 18766);
        s.port = static_cast<uint16_t>(std::clamp<int32>(port, 1024, 65535));
        s.token = sConfigMgr->GetOption<std::string>("WorldMcp.Token", "");
        s.allowWrite = sConfigMgr->GetOption<bool>("WorldMcp.AllowWrite", false);
        s.allowSql = sConfigMgr->GetOption<bool>("WorldMcp.AllowSql", true);
        int32 sqlRows = sConfigMgr->GetOption<int32>("WorldMcp.MaxSqlRows", 100);
        s.maxSqlRows = static_cast<uint32_t>(std::clamp<int32>(sqlRows, 1, 500));
        int32 logLines = sConfigMgr->GetOption<int32>("WorldMcp.MaxLogLines", 400);
        s.maxLogLines = static_cast<uint32_t>(std::clamp<int32>(logLines, 1, 1000));
        return s;
    }

    // 把实际监听端点写到 logs/world-mcp.json，方便多国度顺延端口时定位
    void WriteEndpointFile(std::string const& logsDir, uint16_t port)
    {
        std::string path = logsDir;
        if (!path.empty() && path.back() != '/' && path.back() != '\\')
            path.push_back('/');
        path += "world-mcp.json";
        std::ofstream out(path, std::ios::binary | std::ios::trunc);
        if (!out)
            return;
        out << "{\"name\":\"worldserver-mcp\",\"version\":\"1.0.0\",\"port\":" << port
            << ",\"url\":\"http://127.0.0.1:" << port << "/mcp\"}\n";
    }

    class WorldMcpWorldScript : public WorldScript
    {
    public:
        WorldMcpWorldScript() : WorldScript("world_mcp_world",
            { WORLDHOOK_ON_AFTER_CONFIG_LOAD, WORLDHOOK_ON_STARTUP, WORLDHOOK_ON_UPDATE, WORLDHOOK_ON_SHUTDOWN }) { }

        void OnAfterConfigLoad(bool reload) override
        {
            WorldMcp::Settings s = ReadSettings();
            {
                std::lock_guard<std::mutex> lock(g_settingsMutex);
                g_settings = s;
            }
            if (reload)
                LOG_INFO(LogCat, "配置已重载：启用={} 写操作={} SQL 查询={}",
                    s.enabled ? "是" : "否", s.allowWrite ? "是" : "否", s.allowSql ? "是" : "否");
        }

        void OnStartup() override
        {
            g_stopping.store(false);
            g_pendingTasks.store(0);
            g_startedAt = std::chrono::steady_clock::now();

            WorldMcp::Settings s = WorldMcp::GetSettings();
            if (!s.enabled)
            {
                LOG_INFO(LogCat, "worldserver MCP 未启用（WorldMcp.Enable = 0），跳过启动");
                return;
            }

            g_server = std::make_unique<WorldMcp::HttpServer>();
            std::string error;
            uint16_t bound = g_server->Start(s.bindAddress, s.port, error);
            if (!bound)
            {
                LOG_ERROR(LogCat, "worldserver MCP 启动失败：{}（{}:{}）", error, s.bindAddress, s.port);
                g_server.reset();
                return;
            }
            g_boundPort.store(bound);
            WriteEndpointFile(WorldMcp::LogsDir(), bound);
            LOG_INFO(LogCat, "worldserver MCP 已启动：http://{}:{}/mcp（端口{}；写操作={}；SQL 查询={}；令牌={}）",
                s.bindAddress, bound, bound == s.port ? "按配置" : "顺延",
                s.allowWrite ? "开启" : "关闭", s.allowSql ? "开启" : "关闭", s.token.empty() ? "未设置" : "已设置");
        }

        void OnUpdate(uint32 /*diff*/) override
        {
            DrainWorldTasks();
        }

        void OnShutdown() override
        {
            g_stopping.store(true);
            // 唤醒/释放还在等世界线程的请求（等待方每 100ms 检查 g_stopping）
            if (g_server)
            {
                g_server->Stop();
                g_server.reset();
            }
            g_boundPort.store(0);
            g_pendingTasks.store(0);
            LOG_INFO(LogCat, "worldserver MCP 已停止");
        }
    };
}

namespace WorldMcp
{
    Settings GetSettings()
    {
        std::lock_guard<std::mutex> lock(g_settingsMutex);
        return g_settings;
    }

    uint16_t BoundPort()
    {
        return g_boundPort.load();
    }

    bool RunOnWorldThread(std::function<void()> const& task, uint32_t timeoutMs, std::string& error)
    {
        if (g_stopping.load())
        {
            error = "服务端正在关闭";
            return false;
        }

        auto item = std::make_shared<WorldTask>();
        item->fn = task;
        {
            std::lock_guard<std::mutex> lock(g_taskMutex);
            g_tasks.push_back(item);
            g_pendingTasks.store(g_tasks.size());
        }

        auto const deadline = std::chrono::steady_clock::now() + std::chrono::milliseconds(timeoutMs);
        std::unique_lock<std::mutex> lock(item->mutex);
        while (!item->done)
        {
            if (g_stopping.load())
            {
                error = "服务端正在关闭";
                return false;
            }
            auto now = std::chrono::steady_clock::now();
            if (now >= deadline)
            {
                error = "等待世界线程处理超时";
                return false;
            }
            auto slice = std::min<std::chrono::steady_clock::duration>(
                std::chrono::milliseconds(100), deadline - now);
            item->cv.wait_for(lock, slice);
        }
        error = item->failure;
        return error.empty();
    }

    bool RunCliCommand(std::string const& command, CliResult& result, std::string& error, uint32_t timeoutMs)
    {
        if (g_stopping.load() || World::IsStopped())
        {
            error = "服务端正在关闭";
            return false;
        }

        auto state = std::make_shared<CliCapture>();
        std::future<void> finished = state->Future();
        auto* holder = new CliCommandHolder(state.get(), command.c_str(), &CliCapture::Print, &CliCapture::Finished);
        holder->m_callbackLifetime = state; // 队列命令执行期间保活
        sWorld->QueueCliCommand(holder);

        auto const deadline = std::chrono::steady_clock::now() + std::chrono::milliseconds(timeoutMs);
        while (finished.wait_for(std::chrono::milliseconds(100)) != std::future_status::ready)
        {
            if (g_stopping.load() || World::IsStopped())
            {
                error = "服务端正在关闭，命令未完成";
                return false;
            }
            if (std::chrono::steady_clock::now() >= deadline)
            {
                error = "等待控制台命令执行超时";
                return false;
            }
        }

        result.output = state->Output();
        result.success = state->Success();
        error.clear();
        return true;
    }

    std::string LogsDir()
    {
        std::string dir = sConfigMgr->GetOption<std::string>("LogsDir", "logs");
        if (dir.empty())
            dir = "logs";
        return dir;
    }

    bool ServerStopping()
    {
        return g_stopping.load() || World::IsStopped();
    }

    uint64_t UptimeSeconds()
    {
        auto const now = std::chrono::steady_clock::now();
        if (now < g_startedAt)
            return 0;
        return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::seconds>(now - g_startedAt).count());
    }
}

void AddSC_mod_worldserver_mcp()
{
    new WorldMcpWorldScript();
}
