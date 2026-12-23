#ifndef WORLD_MCP_RUNTIME_H
#define WORLD_MCP_RUNTIME_H

#include <cstdint>
#include <functional>
#include <string>

// By leewheel 2026-12-23 worldserver MCP：运行期配置与跨线程调度接口
// End By leewheel
namespace WorldMcp
{
    struct Settings
    {
        bool enabled = true;
        std::string bindAddress = "127.0.0.1";
        uint16_t port = 18766;
        std::string token;
        bool allowWrite = false;
        bool allowSql = true;
        uint32_t maxSqlRows = 100;
        uint32_t maxLogLines = 400;
    };

    // 当前生效配置（热重载后自动切换，加锁读取）
    Settings GetSettings();

    // 实际监听的端口（未启动返回 0）
    uint16_t BoundPort();

    // 世界线程任务队列：把需要世界线程现场数据的采集投过去执行，HTTP 线程等结果
    bool RunOnWorldThread(std::function<void()> const& task, uint32_t timeoutMs, std::string& error);

    // 通过控制台命令队列执行命令并收集输出（与 SOAP 同一套 QueueCliCommand 机制）
    struct CliResult
    {
        bool success = false;
        std::string output;
    };
    bool RunCliCommand(std::string const& command, CliResult& result, std::string& error, uint32_t timeoutMs = 10000);

    // 日志目录（LogsDir）与运行状态
    std::string LogsDir();
    bool ServerStopping();
    uint64_t UptimeSeconds();
}

#endif
