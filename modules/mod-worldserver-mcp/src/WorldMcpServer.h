#ifndef WORLD_MCP_SERVER_H
#define WORLD_MCP_SERVER_H

#include <cstdint>
#include <memory>
#include <string>

// By leewheel 2026-12-23 worldserver MCP：Boost.Beast HTTP 服务（独立 I/O 线程，默认只监听本机）
// End By leewheel
namespace WorldMcp
{
    class HttpServer
    {
    public:
        HttpServer();
        ~HttpServer();
        HttpServer(HttpServer const&) = delete;
        HttpServer& operator=(HttpServer const&) = delete;

        // 成功返回实际监听端口（端口被占自动顺延，最多尝试 16 个）；失败返回 0 并写 error
        uint16_t Start(std::string const& bindAddress, uint16_t port, std::string& error);
        void Stop();
        bool IsRunning() const;
        uint16_t Port() const;

    private:
        struct Impl;
        std::unique_ptr<Impl> _impl;
    };
}

#endif
