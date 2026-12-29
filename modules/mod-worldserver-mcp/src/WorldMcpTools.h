#ifndef WORLD_MCP_TOOLS_H
#define WORLD_MCP_TOOLS_H

#include <string>

// By leewheel 2026-12-23 worldserver MCP：HTTP 分发与 MCP 工具实现
// End By leewheel
namespace WorldMcp
{
    // HTTP 层解析出来的原始请求（避免把 Beast 类型带进业务代码）
    struct IncomingRequest
    {
        std::string method;
        std::string target;
        std::string authorization; // Authorization 头原文
        std::string tokenHeader;   // X-Mcp-Token 头
        std::string sessionHeader; // Mcp-Session-Id 头
        std::string userAgent;
        std::string host;          // Host 头（防 DNS rebinding 校验）
        std::string origin;        // Origin 头（防网页跨站调用校验）
        std::string body;
    };

    struct HttpReply
    {
        int status = 200;
        std::string contentType = "application/json; charset=utf-8";
        std::string body;
        std::string sessionId; // initialize 响应回填到 Mcp-Session-Id 头
    };

    // HTTP 入口（在网络线程调用，内部自行加锁；只读工具安全，写工具按配置开关）
    HttpReply HandleHttpRequest(IncomingRequest const& request);
}

#endif
