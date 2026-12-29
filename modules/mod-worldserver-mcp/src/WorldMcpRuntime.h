#ifndef WORLD_MCP_RUNTIME_H
#define WORLD_MCP_RUNTIME_H

#include <cstdint>
#include <functional>
#include <string>

// By leewheel 2026-12-23 worldserver MCP：运行期配置与跨线程调度接口
// End By leewheel
//By leewheel 20261226 扩展小助手反馈配置、异步世界线程动作与库端口安全检查
//End By leewheel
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
        uint32_t workerThreads = 4;
        bool requireAuth = true;

        bool assistantEnable = true;
        std::string assistantCommand = "小助手";
        uint32_t rateLimitWindowSec = 600;
        uint32_t rateLimitCount = 10;
        uint32_t duplicateWindowSec = 60;
        float goRadius = 40.0f;
        uint32_t goMaxCount = 50;
        float creatureRadius = 60.0f;
        uint32_t creatureMaxCount = 40;
        uint32_t claimLeaseSeconds = 300;
        uint32_t maxClaimAttempts = 5;
        uint32_t offlineConfirmSec = 5;
        bool allowLiveRelocate = false;
        int32_t protectedDbPort = 0;
        uint32_t webhookTimeoutMs = 5000;
        std::string webhookAllowHosts = "127.0.0.1,localhost";

        //By leewheel 20261228 Agent 连接上线提示配置
        bool announceOnAgentConnect = true;
        std::string agentConnectNotice = "小助手已上线，有什么需求都可以和她沟通";
        uint32_t agentConnectNoticeCooldownSec = 60;
        //End By leewheel
    };

    // 当前生效配置（热重载后自动切换，加锁读取）
    Settings GetSettings();

    // 实际监听的端口（未启动返回 0）
    uint16_t BoundPort();

    // 世界线程任务队列：把需要世界线程现场数据的采集投过去执行，HTTP 线程等结果
    // 注意：task 内严禁捕获调用方栈上变量引用，必须只按值捕获 shared_ptr 堆状态块
    bool RunOnWorldThread(std::function<void()> const& task, uint32_t timeoutMs, std::string& error);

    // 投递一次性动作到世界线程异步执行（不阻塞调用线程；用于给玩家发系统消息等）
    void PostWorldAction(std::function<void()> task);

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

    // 国度与实例标识、Characters 连接端口（解析 worldserver.conf 的 CharacterDatabaseInfo，不写死端口）
    // 受保护端口由配置 WorldMcp.Assistant.ProtectedDbPort 显式指定（默认 0 不限制）
    uint32_t RealmId();
    std::string RealmName();
    std::string InstanceUuid();
    int CharacterDbPort();
    bool IsRepairWriteBlocked();
}

#endif
