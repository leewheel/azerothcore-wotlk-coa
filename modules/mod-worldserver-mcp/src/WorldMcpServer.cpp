#include "WorldMcpServer.h"
#include "WorldMcpTools.h"
#include "Log.h"

#include <boost/asio/dispatch.hpp>
#include <boost/asio/ip/address.hpp>
#include <boost/asio/ip/tcp.hpp>
#include <boost/asio/strand.hpp>
#include <boost/beast/core.hpp>
#include <boost/beast/http.hpp>
#include <boost/beast/version.hpp>

#include <atomic>
#include <chrono>
#include <memory>
#include <optional>
#include <string>
#include <thread>
#include <utility>
#include <vector>

// By leewheel 2026-12-23 worldserver MCP：内置 HTTP/1.1 服务（Boost.Beast），处理 MCP Streamable HTTP
// End By leewheel
namespace WorldMcp
{
    namespace beast = boost::beast;
    namespace http = beast::http;
    namespace net = boost::asio;
    using tcp = net::ip::tcp;

    namespace
    {
        constexpr size_t MaxRequestBody = 256 * 1024; // 请求体上限 256KB
        constexpr size_t WorkerThreads = 2;           // 固定 2 个工作线程，避免占满 CPU
        constexpr uint32_t PortProbeCount = 16;       // 端口被占时顺延探测个数

        class Session : public std::enable_shared_from_this<Session>
        {
        public:
            Session(tcp::socket&& socket, std::shared_ptr<std::atomic<bool>> stopping)
                : _stream(std::move(socket)), _stopping(std::move(stopping)) { }

            void Run()
            {
                net::dispatch(_stream.get_executor(), beast::bind_front_handler(&Session::DoRead, shared_from_this()));
            }

        private:
            void DoRead()
            {
                _parser.emplace();
                _parser->body_limit(MaxRequestBody);
                _stream.expires_after(std::chrono::seconds(30));
                http::async_read(_stream, _buffer, *_parser,
                    beast::bind_front_handler(&Session::OnRead, shared_from_this()));
            }

            void OnRead(beast::error_code ec, std::size_t bytes)
            {
                boost::ignore_unused(bytes);
                if (ec)
                {
                    if (ec == http::error::body_limit)
                    {
                        SendPlain(413, "{\"error\":\"请求体过大（上限 256KB）\"}");
                        return;
                    }
                    // 对端断开 / 超时 / 非法 HTTP：直接收尾，不刷日志
                    Close();
                    return;
                }

                http::request<http::string_body> const& req = _parser->get();
                IncomingRequest in;
                in.method = std::string(req.method_string());
                in.target = std::string(req.target());
                in.body = req.body();
                for (auto const& field : req)
                {
                    auto name = field.name_string();
                    if (beast::iequals(name, "Authorization"))
                        in.authorization = std::string(field.value());
                    else if (beast::iequals(name, "X-Mcp-Token"))
                        in.tokenHeader = std::string(field.value());
                    else if (beast::iequals(name, "Mcp-Session-Id"))
                        in.sessionHeader = std::string(field.value());
                    else if (beast::iequals(name, "User-Agent"))
                        in.userAgent = std::string(field.value());
                }

                // 先发 100-continue 的场景不需要：Beast 已读完整个请求体
                HttpReply out;
                try
                {
                    out = HandleHttpRequest(in);
                }
                catch (std::exception const& e)
                {
                    LOG_ERROR("module.worldmcp", "处理 MCP 请求异常：{}", e.what());
                    out.status = 500;
                    out.body = "{\"error\":\"内部处理异常\"}";
                }

                auto res = std::make_shared<http::response<http::string_body>>(
                    static_cast<http::status>(out.status), req.version());
                res->set(http::field::server, "worldserver-mcp");
                res->set(http::field::content_type, out.contentType);
                res->set(http::field::cache_control, "no-store");
                if (!out.sessionId.empty())
                    res->set(beast::string_view("Mcp-Session-Id"),
                        beast::string_view(out.sessionId.data(), out.sessionId.size()));
                res->keep_alive(false);
                res->body() = std::move(out.body);
                res->prepare_payload();

                _response = std::move(res);
                _stream.expires_after(std::chrono::seconds(30));
                http::async_write(_stream, *_response,
                    beast::bind_front_handler(&Session::OnWrite, shared_from_this()));
            }

            void SendPlain(int status, std::string body)
            {
                auto res = std::make_shared<http::response<http::string_body>>(
                    static_cast<http::status>(status), 11);
                res->set(http::field::server, "worldserver-mcp");
                res->set(http::field::content_type, "application/json; charset=utf-8");
                res->keep_alive(false);
                res->body() = std::move(body);
                res->prepare_payload();
                _response = std::move(res);
                _stream.expires_after(std::chrono::seconds(10));
                http::async_write(_stream, *_response,
                    beast::bind_front_handler(&Session::OnWrite, shared_from_this()));
            }

            void OnWrite(beast::error_code ec, std::size_t bytes)
            {
                boost::ignore_unused(ec, bytes);
                Close();
            }

            void Close()
            {
                boost::system::error_code ec;
                _stream.socket().shutdown(tcp::socket::shutdown_both, ec);
                _stream.socket().close(ec);
            }

            beast::tcp_stream _stream;
            beast::flat_buffer _buffer;
            std::optional<http::request_parser<http::string_body>> _parser;
            std::shared_ptr<http::response<http::string_body>> _response;
            std::shared_ptr<std::atomic<bool>> _stopping;
        };

        class Listener : public std::enable_shared_from_this<Listener>
        {
        public:
            Listener(net::io_context& ioc, tcp::acceptor&& acceptor, std::shared_ptr<std::atomic<bool>> stopping)
                : _ioc(ioc), _acceptor(std::move(acceptor)), _stopping(std::move(stopping)) { }

            void Run()
            {
                DoAccept();
            }

            void Close()
            {
                boost::system::error_code ec;
                _acceptor.close(ec);
            }

        private:
            void DoAccept()
            {
                _acceptor.async_accept(net::make_strand(_ioc),
                    beast::bind_front_handler(&Listener::OnAccept, shared_from_this()));
            }

            void OnAccept(beast::error_code ec, tcp::socket socket)
            {
                if (ec)
                {
                    if (ec != net::error::operation_aborted && !_stopping->load())
                        LOG_ERROR("module.worldmcp", "MCP 接受连接失败：{}", ec.message());
                    return;
                }
                std::make_shared<Session>(std::move(socket), _stopping)->Run();
                DoAccept();
            }

            net::io_context& _ioc;
            tcp::acceptor _acceptor;
            std::shared_ptr<std::atomic<bool>> _stopping;
        };
    }

    struct HttpServer::Impl
    {
        net::io_context ioc;
        std::shared_ptr<Listener> listener;
        std::unique_ptr<net::executor_work_guard<net::io_context::executor_type>> work;
        std::vector<std::thread> threads;
        std::shared_ptr<std::atomic<bool>> stopping = std::make_shared<std::atomic<bool>>(false);
        uint16_t boundPort = 0;
        bool running = false;
    };

    HttpServer::HttpServer() : _impl(std::make_unique<Impl>()) { }

    HttpServer::~HttpServer()
    {
        Stop();
    }

    uint16_t HttpServer::Start(std::string const& bindAddress, uint16_t port, std::string& error)
    {
        if (_impl->running)
        {
            error = "MCP 服务已在运行";
            return 0;
        }

        boost::system::error_code ec;
        net::ip::address address = net::ip::make_address(bindAddress, ec);
        if (ec)
        {
            error = "监听地址无效：" + bindAddress;
            return 0;
        }

        std::string lastError;
        for (uint32_t offset = 0; offset < PortProbeCount; ++offset)
        {
            uint32_t candidate = static_cast<uint32_t>(port) + offset;
            if (candidate > 65535)
                break;

            tcp::acceptor acceptor(_impl->ioc);
            boost::system::error_code probe;
            tcp::endpoint endpoint(address, static_cast<uint16_t>(candidate));
            acceptor.open(endpoint.protocol(), probe);
            if (probe)
            {
                lastError = probe.message();
                break; // 地址族不支持，顺延端口也救不了
            }
            acceptor.set_option(net::socket_base::reuse_address(true), probe);
            acceptor.bind(endpoint, probe);
            if (probe)
            {
                lastError = probe.message();
                acceptor.close(probe);
                continue; // 端口被占，试下一个
            }
            acceptor.listen(net::socket_base::max_listen_connections, probe);
            if (probe)
            {
                lastError = probe.message();
                acceptor.close(probe);
                continue;
            }

            _impl->listener = std::make_shared<Listener>(_impl->ioc, std::move(acceptor), _impl->stopping);
            _impl->boundPort = static_cast<uint16_t>(candidate);
            break;
        }

        if (!_impl->listener)
        {
            error = "端口 " + std::to_string(port) + " 起连续 " + std::to_string(PortProbeCount)
                + " 个端口都无法监听：" + lastError;
            return 0;
        }

        _impl->stopping->store(false);
        _impl->work = std::make_unique<net::executor_work_guard<net::io_context::executor_type>>(
            net::make_work_guard(_impl->ioc));
        _impl->listener->Run();
        for (size_t i = 0; i < WorkerThreads; ++i)
            _impl->threads.emplace_back([impl = _impl.get()]() { impl->ioc.run(); });
        _impl->running = true;
        return _impl->boundPort;
    }

    void HttpServer::Stop()
    {
        if (!_impl || !_impl->running)
            return;

        _impl->stopping->store(true);
        _impl->ioc.stop();
        for (auto& thread : _impl->threads)
        {
            if (thread.joinable())
                thread.join();
        }
        _impl->threads.clear();
        _impl->work.reset();
        if (_impl->listener)
        {
            _impl->listener->Close();
            _impl->listener.reset();
        }
        _impl->boundPort = 0;
        _impl->running = false;
    }

    bool HttpServer::IsRunning() const
    {
        return _impl && _impl->running;
    }

    uint16_t HttpServer::Port() const
    {
        return _impl ? _impl->boundPort : 0;
    }
}
