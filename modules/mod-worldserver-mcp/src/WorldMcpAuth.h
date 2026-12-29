#ifndef WORLD_MCP_AUTH_H
#define WORLD_MCP_AUTH_H

#include "WorldMcpJson.h"

#include <cstdint>
#include <string>
#include <string_view>

//By leewheel 20261226 worldserver MCP 多 Agent 独立密钥、scope 权限、限流与审计接口
//End By leewheel
namespace WorldMcp
{
    struct IncomingRequest;

    struct Caller
    {
        std::string agentId;
        std::string keyHash;
        std::string scopes;
        uint32_t ratePerMin = 120;

        bool IsAdmin() const;
    };

    std::string Sha256Hex(std::string_view data);
    std::string RandomHex(size_t byteCount);

    // 鉴权只认自定义请求头（Authorization: Bearer / X-Mcp-Token），拒绝 URL token 参数
    bool Authenticate(IncomingRequest const& request, Caller& out, std::string& error);

    // 启动期确保至少有一把可用管理员 Key（优先使用配置 WorldMcp.Token）
    void EnsureBootstrapAdminKey();
    void InvalidateKeyCache(std::string const& keyHash = std::string());

    bool CallerHasScope(Caller const& caller, std::string const& scope);
    bool IsToolVisible(Caller const& caller, std::string const& toolName);
    bool IsToolCallAllowed(Caller const& caller, std::string const& toolName, Json const& args, std::string& denyReason);

    bool CheckRateLimit(Caller const& caller);

    // 后台维护线程统一批量执行非事务型轻量 SQL（审计、心跳等），HTTP 线程只入队不阻塞
    void QueueAsyncSql(std::string sql);
    void RecordAudit(Caller const& caller, std::string const& tool, uint64_t ticketId, bool ok, uint32_t durationMs, std::string const& summary);
    void FlushAsyncSql(uint32_t maxStatements = 200);
}

#endif
