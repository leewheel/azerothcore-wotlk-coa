#include "WorldMcpRuntime.h"
#include "WorldMcpServer.h"
#include "WorldMcpAssistant.h"
#include "WorldMcpAuth.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "World.h"
#include "WorldScript.h"

#include <algorithm>
#include <atomic>
#include <chrono>
#include <condition_variable>
#include <cstdio>
#include <deque>
#include <filesystem>
#include <fstream>
#include <future>
#include <memory>
#include <mutex>
#include <string>
#include <utility>
#include <vector>

#ifdef _WIN32
#include <windows.h>
#endif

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

    //By leewheel 20261226 世界线程任务支持超时取消（防栈引用悬垂）与单 tick 时间预算
    //End By leewheel
    struct WorldTask
    {
        std::function<void()> fn;
        std::mutex mutex;
        std::condition_variable cv;
        std::atomic<bool> cancelled{ false };
        bool done = false;
        std::string failure;
    };

    std::mutex g_taskMutex;
    std::deque<std::shared_ptr<WorldTask>> g_tasks;

    std::mutex g_asyncActionMutex;
    std::deque<std::function<void()>> g_asyncActions;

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
        auto const tickStart = std::chrono::steady_clock::now();
        auto elapsedMs = [&tickStart]()
        {
            return std::chrono::duration_cast<std::chrono::milliseconds>(std::chrono::steady_clock::now() - tickStart).count();
        };

        if (g_pendingTasks.load() > 0)
        {
            auto pending = TakePendingTasks();
            size_t idx = 0;
            size_t executedCount = 0;
            for (; idx < pending.size(); ++idx)
            {
                auto& task = pending[idx];
                if (task->cancelled.load())
                {
                    std::lock_guard<std::mutex> lock(task->mutex);
                    task->done = true;
                    task->cv.notify_all();
                    continue;
                }
                // 首个任务总是放行，后续任务受单 tick 3ms / 16 个预算约束，剩余按原顺序放回队列头
                if (executedCount > 0 && (executedCount >= 16 || elapsedMs() >= 3))
                    break;
                ++executedCount;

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

            if (idx < pending.size())
            {
                std::lock_guard<std::mutex> lock(g_taskMutex);
                std::deque<std::shared_ptr<WorldTask>> merged;
                for (size_t i = idx; i < pending.size(); ++i)
                    merged.push_back(std::move(pending[i]));
                merged.insert(merged.end(), std::make_move_iterator(g_tasks.begin()), std::make_move_iterator(g_tasks.end()));
                g_tasks.swap(merged);
                g_pendingTasks.store(g_tasks.size());
            }
        }

        // 异步世界动作（给玩家发消息、离线复核等）限量执行，不阻塞游戏帧
        std::deque<std::function<void()>> actions;
        {
            std::lock_guard<std::mutex> lock(g_asyncActionMutex);
            size_t const takeCount = std::min<size_t>(g_asyncActions.size(), 32);
            for (size_t i = 0; i < takeCount; ++i)
            {
                actions.push_back(std::move(g_asyncActions.front()));
                g_asyncActions.pop_front();
            }
        }
        for (auto& fn : actions)
        {
            if (!fn)
                continue;
            try
            {
                fn();
            }
            catch (...)
            {
                LOG_ERROR(LogCat, "worldserver MCP 异步世界动作执行异常（已忽略单条）");
            }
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

    //By leewheel 20261226 读取扩展配置项
    //End By leewheel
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

        int32 workers = sConfigMgr->GetOption<int32>("WorldMcp.WorkerThreads", 4);
        s.workerThreads = static_cast<uint32_t>(std::clamp<int32>(workers, 2, 8));
        s.requireAuth = sConfigMgr->GetOption<bool>("WorldMcp.RequireAuth", true);

        s.assistantEnable = sConfigMgr->GetOption<bool>("WorldMcp.Assistant.Enable", true);
        s.assistantCommand = sConfigMgr->GetOption<std::string>("WorldMcp.Assistant.Command", "小助手");
        s.rateLimitWindowSec = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.RateLimitWindowSec", 600), 60, 86400));
        s.rateLimitCount = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.RateLimitCount", 10), 1, 1000));
        s.duplicateWindowSec = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.DuplicateWindowSec", 60), 0, 3600));
        s.goRadius = std::clamp(sConfigMgr->GetOption<float>("WorldMcp.Assistant.GoRadius", 40.0f), 10.0f, 100.0f);
        s.goMaxCount = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.GoMaxCount", 50), 5, 80));
        s.creatureRadius = std::clamp(sConfigMgr->GetOption<float>("WorldMcp.Assistant.CreatureRadius", 60.0f), 10.0f, 100.0f);
        s.creatureMaxCount = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.CreatureMaxCount", 40), 5, 60));
        s.claimLeaseSeconds = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.ClaimLeaseSeconds", 300), 60, 1800));
        s.maxClaimAttempts = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.MaxClaimAttempts", 5), 1, 20));
        s.offlineConfirmSec = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.OfflineConfirmSec", 5), 2, 60));
        s.allowLiveRelocate = sConfigMgr->GetOption<bool>("WorldMcp.Assistant.AllowLiveRelocate", false);
        s.protectedDbPort = std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.Assistant.ProtectedDbPort", 0), 0, 65535);
        s.webhookTimeoutMs = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.WebhookTimeoutMs", 5000), 1000, 15000));
        s.webhookAllowHosts = sConfigMgr->GetOption<std::string>("WorldMcp.WebhookAllowHosts", "127.0.0.1,localhost");
        //By leewheel 20261228 Agent 连接上线提示配置
        s.announceOnAgentConnect = sConfigMgr->GetOption<bool>("WorldMcp.AnnounceOnAgentConnect", true);
        s.agentConnectNotice = sConfigMgr->GetOption<std::string>("WorldMcp.AgentConnectNotice", "小助手已上线，有什么需求都可以和她沟通");
        s.agentConnectNoticeCooldownSec = static_cast<uint32_t>(std::clamp<int32>(sConfigMgr->GetOption<int32>("WorldMcp.AgentConnectNoticeCooldownSec", 60), 0, 3600));
        //End By leewheel
        return s;
    }

    // 原子写实际监听端点文件（先写 .tmp 再替换），避免多 Agent 读到半截 JSON
    void WriteEndpointFile(std::string const& logsDir, uint16_t port)
    {
        //By leewheel 20261226 确保 LogsDir 目录存在且写盘结果可感知（目录不存在时 ofstream 会静默失败导致 Agent 找不到端口）
        std::error_code ec;
        std::filesystem::create_directories(logsDir, ec);
        std::string path = logsDir;
        if (!path.empty() && path.back() != '/' && path.back() != '\\')
            path.push_back('/');
        path += "world-mcp.json";
        std::string const tmpPath = path + ".tmp";
        {
            WorldMcp::Json doc = WorldMcp::Json::Object();
            doc.Set("name", "worldserver-mcp");
            doc.Set("version", "2.0.0");
            doc.Set("port", static_cast<int64_t>(port));
            doc.Set("url", "http://127.0.0.1:" + std::to_string(port) + "/mcp");
            doc.Set("realmId", static_cast<int64_t>(WorldMcp::RealmId()));
            doc.Set("realmName", WorldMcp::RealmName());
#ifdef _WIN32
            doc.Set("pid", static_cast<int64_t>(GetCurrentProcessId()));
#endif
            doc.Set("instanceUuid", WorldMcp::InstanceUuid());
            std::ofstream out(tmpPath, std::ios::binary | std::ios::trunc);
            if (!out)
            {
                LOG_ERROR(LogCat, "worldserver MCP 无法写入端点临时文件：{}", tmpPath);
                return;
            }
            out << doc.Dump() << "\n";
            out.flush();
            if (!out.good())
            {
                LOG_ERROR(LogCat, "worldserver MCP 写入端点文件内容失败：{}", tmpPath);
                return;
            }
        }
#ifdef _WIN32
        if (!MoveFileExA(tmpPath.c_str(), path.c_str(), MOVEFILE_REPLACE_EXISTING))
        {
            std::remove(path.c_str());
            if (std::rename(tmpPath.c_str(), path.c_str()) != 0)
                LOG_ERROR(LogCat, "worldserver MCP 替换端点文件失败：{}", path);
        }
#else
        if (std::rename(tmpPath.c_str(), path.c_str()) != 0)
            LOG_ERROR(LogCat, "worldserver MCP 替换端点文件失败：{}", path);
#endif
        //End By leewheel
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

            //By leewheel 20261226 小助手后台流水线独立于 HTTP 端点开关（先确保鉴权密钥就绪再开监听）
            //End By leewheel
            if (s.assistantEnable)
                WorldMcp::Assistant::Start();

            if (!s.enabled)
            {
                LOG_INFO(LogCat, "worldserver MCP HTTP 端点未启用（WorldMcp.Enable = 0），跳过端口监听");
                return;
            }

            if (s.bindAddress != "127.0.0.1" && s.bindAddress != "localhost" && s.token.empty())
                LOG_WARN(LogCat, "worldserver MCP 监听非回环地址 {} 且未配置固定 WorldMcp.Token，将强制依赖数据库中的 API Key 鉴权", s.bindAddress);

            WorldMcp::EnsureBootstrapAdminKey();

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
            LOG_INFO(LogCat, "worldserver MCP 已启动：http://{}:{}/mcp（端口{}；写操作={}；SQL 查询={}；强制头令牌鉴权={}；小助手={}）",
                s.bindAddress, bound, bound == s.port ? "按配置" : "顺延",
                s.allowWrite ? "开启" : "关闭", s.allowSql ? "开启" : "关闭",
                (s.requireAuth || !s.token.empty()) ? "开启" : "关闭", s.assistantEnable ? "开启" : "关闭");
        }

        void OnUpdate(uint32 diff) override
        {
            DrainWorldTasks();
            //By leewheel 20261226 驱动小助手玩家通知与离线查询回调（世界线程）
            //End By leewheel
            WorldMcp::Assistant::OnWorldUpdate(diff);
        }

        void OnShutdown() override
        {
            g_stopping.store(true);
            // 先停 HTTP 端口拒绝新请求，再停小助手后台 worker（未完成单写 spill 文件保底）
            if (g_server)
            {
                g_server->Stop();
                g_server.reset();
            }
            WorldMcp::Assistant::Stop();
            g_boundPort.store(0);
            {
                std::lock_guard<std::mutex> lock(g_taskMutex);
                for (auto& t : g_tasks)
                    t->cancelled.store(true);
                g_pendingTasks.store(0);
            }
            {
                std::lock_guard<std::mutex> lock(g_asyncActionMutex);
                g_asyncActions.clear();
            }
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
                item->cancelled.store(true);
                error = "服务端正在关闭";
                return false;
            }
            auto now = std::chrono::steady_clock::now();
            if (now >= deadline)
            {
                //By leewheel 20261226 超时后取消任务，防止队列稍后执行时访问调用方已释放资源
                //End By leewheel
                item->cancelled.store(true);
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

    //By leewheel 20261226 非阻塞投递世界线程动作（不等待返回）
    //End By leewheel
    void PostWorldAction(std::function<void()> task)
    {
        if (!task || g_stopping.load())
            return;
        std::lock_guard<std::mutex> lock(g_asyncActionMutex);
        if (g_asyncActions.size() < 5000)
            g_asyncActions.push_back(std::move(task));
    }

    uint32_t RealmId()
    {
        return static_cast<uint32_t>(std::max<int32>(0, sConfigMgr->GetOption<int32>("RealmID", 0)));
    }

    std::string RealmName()
    {
        return sWorld ? sWorld->GetRealmName() : std::string();
    }

    std::string InstanceUuid()
    {
        static std::string const instanceId = []()
        {
            uint64_t const nowSec = static_cast<uint64_t>(
                std::chrono::duration_cast<std::chrono::seconds>(std::chrono::system_clock::now().time_since_epoch()).count());
#ifdef _WIN32
            uint32_t const pid = GetCurrentProcessId();
#else
            uint32_t const pid = 0;
#endif
            return std::to_string(pid) + "-" + std::to_string(nowSec);
        }();
        return instanceId;
    }

    // 从运行配置 CharacterDatabaseInfo（host;port;user;pass;db）解析端口，不写死端口号
    int CharacterDbPort()
    {
        std::string const info = sConfigMgr->GetOption<std::string>("CharacterDatabaseInfo", "");
        size_t const firstSep = info.find(';');
        if (firstSep == std::string::npos)
            return 0;
        size_t const secondSep = info.find(';', firstSep + 1);
        std::string const portText = info.substr(firstSep + 1,
            secondSep == std::string::npos ? std::string::npos : secondSep - (firstSep + 1));
        try
        {
            return std::stoi(portText);
        }
        catch (...)
        {
            return 0;
        }
    }

    bool IsRepairWriteBlocked()
    {
        int32_t const protectedPort = GetSettings().protectedDbPort;
        return protectedPort > 0 && CharacterDbPort() == protectedPort;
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
    //By leewheel 20261226 注册小助手玩家钩子和 .小助手 聊天指令
    //End By leewheel
    WorldMcp::Assistant::RegisterAssistantScripts();
}
