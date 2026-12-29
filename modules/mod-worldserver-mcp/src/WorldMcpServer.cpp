#include "WorldMcpServer.h"
#include "WorldMcpTools.h"
#include "WorldMcpRuntime.h"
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
#include <sstream>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#ifdef _WIN32
#include <windows.h>
#endif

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
        constexpr uint32_t PortProbeCount = 16;       // 端口被占时顺延探测个数

        //By leewheel 20261226 SEH 硬件异常保护：防止任何单个 MCP 工具的访问违例/栈溢出等 AV 崩溃整个 worldserver
        //外部 Agent 可任意调用工具，必须在 HTTP 边界把 SEH 拦截为 500 响应并记录现场，保证游戏服务永续运行
#ifdef _WIN32
        struct SehCapture
        {
            unsigned long code = 0;
            void* faultIp = nullptr;
            unsigned long long frames[24] = {};
            unsigned short frameCount = 0;
        };

        int SehCaptureFilter(unsigned int code, EXCEPTION_POINTERS* ep, SehCapture* cap)
        {
            if (cap)
            {
                cap->code = code;
                if (ep && ep->ExceptionRecord)
                    cap->faultIp = ep->ExceptionRecord->ExceptionAddress;
                cap->frameCount = CaptureStackBackTrace(0, 24, reinterpret_cast<void**>(cap->frames), nullptr);
            }
            return EXCEPTION_EXECUTE_HANDLER;
        }

        // 把带析构临时量的构造/赋值放到独立辅助函数，保证 __try/__except 所在函数词法作用域零 C++ 析构临时对象
        void CallHandleInto(IncomingRequest const& in, HttpReply* out)
        {
            if (out)
                *out = HandleHttpRequest(in);
        }

        void FillSehErrorReply(HttpReply* out)
        {
            if (!out)
                return;
            out->status = 500;
            out->contentType = "application/json; charset=utf-8";
            out->sessionId.clear();
            out->body = "{\"error\":\"MCP 工具发生内部硬件异常，已被 SEH 保护拦截并记录日志，服务端继续运行\"}";
        }

        // 独立函数内使用 __try/__except（本函数内不声明带析构函数的局部 C++ 对象与临时量，规避 MSVC C2712）
        void DispatchWithSehGuard(IncomingRequest const& in, HttpReply& out, SehCapture& cap)
        {
            __try
            {
                CallHandleInto(in, &out);
            }
            __except (SehCaptureFilter(GetExceptionCode(), GetExceptionInformation(), &cap))
            {
                FillSehErrorReply(&out);
            }
        }
#endif
        //End By leewheel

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
                    else if (beast::iequals(name, "Host"))
                        in.host = std::string(field.value());
                    else if (beast::iequals(name, "Origin"))
                        in.origin = std::string(field.value());
                }

                // 先发 100-continue 的场景不需要：Beast 已读完整个请求体
                HttpReply out;
                try
                {
                    //By leewheel 20261226 接入 SEH 硬件异常保护（捕获时打印模块相对偏移栈帧，便于用 PDB 精确定位）
#ifdef _WIN32
                    SehCapture cap;
                    DispatchWithSehGuard(in, out, cap);
                    if (cap.code != 0)
                    {
                        std::ostringstream oss;
                        void* modBase = reinterpret_cast<void*>(GetModuleHandleA(nullptr));
                        oss << "MCP 请求触发 SEH 保护拦截，异常码=0x" << std::hex << cap.code
                            << " 指令地址=0x" << reinterpret_cast<uintptr_t>(cap.faultIp)
                            << " 模块RVA=0x" << (reinterpret_cast<uintptr_t>(cap.faultIp) - reinterpret_cast<uintptr_t>(modBase))
                            << " 调用栈RVA=";
                        for (unsigned short i = 0; i < cap.frameCount; ++i)
                        {
                            if (i)
                                oss << ",";
                            oss << std::hex << (cap.frames[i] - reinterpret_cast<unsigned long long>(modBase));
                        }
                        LOG_ERROR("module.worldmcp", "{}", oss.str());
                    }
#else
                    out = HandleHttpRequest(in);
#endif
                    //End By leewheel
                }
                catch (std::exception const& e)
                {
                    LOG_ERROR("module.worldmcp", "处理 MCP 请求异常：{}", e.what());
                    out.status = 500;
                    out.contentType = "application/json; charset=utf-8";
                    out.body = "{\"error\":\"内部处理异常\"}";
                }

                auto res = std::make_shared<http::response<http::string_body>>(
                    static_cast<http::status>(out.status), req.version());
                res->set(http::field::server, "worldserver-mcp");
                if (!out.contentType.empty())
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
            //By leewheel 20261228 Windows 下 SO_REUSEADDR 允许后启动进程抢占已监听端口（多实例同绑 18766 串台 401），改用原生独占端口绑定
#ifdef _WIN32
            BOOL exclusive = TRUE;
            if (::setsockopt(static_cast<SOCKET>(acceptor.native_handle()), SOL_SOCKET, SO_EXCLUSIVEADDRUSE,
                             reinterpret_cast<char const*>(&exclusive), sizeof(exclusive)) != 0)
            {
                lastError = "设置端口独占失败";
                acceptor.close(probe);
                continue;
            }
#else
            acceptor.set_option(net::socket_base::reuse_address(true), probe);
            if (probe)
            {
                lastError = probe.message();
                acceptor.close(probe);
                continue;
            }
#endif
            //End By leewheel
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
        //By leewheel 20261226 HTTP 工作线程数支持从配置读取
        //End By leewheel
        uint32_t const workerCount = std::max<uint32_t>(2, GetSettings().workerThreads);
        for (size_t i = 0; i < workerCount; ++i)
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
