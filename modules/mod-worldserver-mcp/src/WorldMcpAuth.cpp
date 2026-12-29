#include "WorldMcpAuth.h"
#include "WorldMcpTools.h"
#include "WorldMcpRuntime.h"
#include "DatabaseEnv.h"
#include "QueryResult.h"
#include "Log.h"

#include <algorithm>
#include <array>
#include <chrono>
#include <cctype>
#include <cstdio>
#include <cstring>
#include <deque>
#include <filesystem>
#include <fstream>
#include <mutex>
#include <random>
#include <unordered_map>
#include <vector>

//By leewheel 20261226 MCP 鉴权、密钥哈希与权限审计实现（自带 SHA-256，无外部链接依赖）
//End By leewheel
namespace WorldMcp
{
    namespace
    {
        constexpr char const* LogCat = "module.worldmcp";

        uint32_t RotR(uint32_t x, uint32_t n) { return (x >> n) | (x << (32 - n)); }

        std::string_view TrimView(std::string_view s)
        {
            size_t b = 0;
            size_t e = s.size();
            while (b < e && std::isspace(static_cast<unsigned char>(s[b])))
                ++b;
            while (e > b && std::isspace(static_cast<unsigned char>(s[e - 1])))
                --e;
            return s.substr(b, e - b);
        }

        bool EqualsIgnoreCase(std::string_view a, std::string_view b)
        {
            if (a.size() != b.size())
                return false;
            for (size_t i = 0; i < a.size(); ++i)
                if (std::tolower(static_cast<unsigned char>(a[i])) != std::tolower(static_cast<unsigned char>(b[i])))
                    return false;
            return true;
        }

        bool StartsIgnoreCase(std::string_view s, std::string_view prefix)
        {
            return s.size() >= prefix.size() && EqualsIgnoreCase(s.substr(0, prefix.size()), prefix);
        }

        bool ConstantTimeEqual(std::string const& a, std::string const& b)
        {
            if (a.size() != b.size())
                return false;
            unsigned char diff = 0;
            for (size_t i = 0; i < a.size(); ++i)
                diff |= static_cast<unsigned char>(a[i] ^ b[i]);
            return diff == 0;
        }

        uint64_t NowMs()
        {
            return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
                std::chrono::steady_clock::now().time_since_epoch()).count());
        }

        std::string EscapeSqlLocal(std::string const& s)
        {
            std::string out;
            out.reserve(s.size() + 16);
            for (char c : s)
            {
                switch (c)
                {
                    case '\\': out += "\\\\"; break;
                    case '\'': out += "\\'"; break;
                    case '"': out += "\\\""; break;
                    case '\0': out += "\\0"; break;
                    case '\n': out += "\\n"; break;
                    case '\r': out += "\\r"; break;
                    case '\x1a': out += "\\Z"; break;
                    default: out.push_back(c); break;
                }
            }
            return out;
        }

        struct CachedKey
        {
            Caller caller;
            bool valid = false;
            uint64_t loadedAtMs = 0;
        };

        struct RateBucket
        {
            uint64_t windowStartSec = 0;
            uint32_t count = 0;
        };

        std::mutex g_cacheMutex;
        std::unordered_map<std::string, CachedKey> g_keyCache;

        std::mutex g_rateMutex;
        std::unordered_map<std::string, RateBucket> g_rateBuckets;

        std::mutex g_sqlQueueMutex;
        std::deque<std::string> g_asyncSqlQueue;

        // 数据库迁移尚未应用时的内存兜底管理员令牌哈希（只活在内存，令牌明文写入本地文件）
        std::string g_runtimeFallbackHash;
        uint64_t g_lastBootstrapCheckMs = 0;

        std::vector<std::string> SplitScopes(std::string const& raw)
        {
            std::vector<std::string> out;
            std::string cur;
            for (char c : raw)
            {
                if (c == ',' || c == ' ' || c == ';' || c == '\t')
                {
                    if (!cur.empty())
                    {
                        out.push_back(cur);
                        cur.clear();
                    }
                }
                else
                    cur.push_back(c);
            }
            if (!cur.empty())
                out.push_back(cur);
            return out;
        }

        bool IsObserveTool(std::string const& t)
        {
            static std::vector<std::string> const names = {
                "server_status", "players_online", "player_detail", "creature_lookup", "gameobject_lookup",
                "quest_lookup", "item_lookup", "log_tail", "placement_check", "quest_diagnose"
            };
            return std::find(names.begin(), names.end(), t) != names.end();
        }

        bool IsBotTool(std::string const& t)
        {
            return t.rfind("bot_", 0) == 0;
        }
    }

    std::string Sha256Hex(std::string_view data)
    {
        static uint32_t const k[64] = {
            0x428a2f98U, 0x71374491U, 0xb5c0fbcfU, 0xe9b5dba5U, 0x3956c25bU, 0x59f111f1U, 0x923f82a4U, 0xab1c5ed5U,
            0xd807aa98U, 0x12835b01U, 0x243185beU, 0x550c7dc3U, 0x72be5d74U, 0x80deb1feU, 0x9bdc06a7U, 0xc19bf174U,
            0xe49b69c1U, 0xefbe4786U, 0x0fc19dc6U, 0x240ca1ccU, 0x2de92c6fU, 0x4a7484aaU, 0x5cb0a9dcU, 0x76f988daU,
            0x983e5152U, 0xa831c66dU, 0xb00327c8U, 0xbf597fc7U, 0xc6e00bf3U, 0xd5a79147U, 0x06ca6351U, 0x14292967U,
            0x27b70a85U, 0x2e1b2138U, 0x4d2c6dfcU, 0x53380d13U, 0x650a7354U, 0x766a0abbU, 0x81c2c92eU, 0x92722c85U,
            0xa2bfe8a1U, 0xa81a664bU, 0xc24b8b70U, 0xc76c51a3U, 0xd192e819U, 0xd6990624U, 0xf40e3585U, 0x106aa070U,
            0x19a4c116U, 0x1e376c08U, 0x2748774cU, 0x34b0bcb5U, 0x391c0cb3U, 0x4ed8aa4aU, 0x5b9cca4fU, 0x682e6ff3U,
            0x748f82eeU, 0x78a5636fU, 0x84c87814U, 0x8cc70208U, 0x90befffaU, 0xa4506cebU, 0xbef9a3f7U, 0xc67178f2U
        };

        uint32_t h[8] = {
            0x6a09e667U, 0xbb67ae85U, 0x3c6ef372U, 0xa54ff53aU,
            0x510e527fU, 0x9b05688cU, 0x1f83d9abU, 0x5be0cd19U
        };

        std::vector<uint8_t> msg(data.begin(), data.end());
        uint64_t const bitLen = static_cast<uint64_t>(msg.size()) * 8ULL;
        msg.push_back(0x80U);
        while (msg.size() % 64 != 56)
            msg.push_back(0U);
        for (int i = 7; i >= 0; --i)
            msg.push_back(static_cast<uint8_t>((bitLen >> (i * 8)) & 0xFF));

        for (size_t offset = 0; offset < msg.size(); offset += 64)
        {
            uint32_t w[64];
            for (int i = 0; i < 16; ++i)
            {
                size_t p = offset + i * 4;
                w[i] = (static_cast<uint32_t>(msg[p]) << 24) |
                       (static_cast<uint32_t>(msg[p + 1]) << 16) |
                       (static_cast<uint32_t>(msg[p + 2]) << 8) |
                       static_cast<uint32_t>(msg[p + 3]);
            }
            for (int i = 16; i < 64; ++i)
            {
                uint32_t s0 = RotR(w[i - 15], 7) ^ RotR(w[i - 15], 18) ^ (w[i - 15] >> 3);
                uint32_t s1 = RotR(w[i - 2], 17) ^ RotR(w[i - 2], 19) ^ (w[i - 2] >> 10);
                w[i] = w[i - 16] + s0 + w[i - 7] + s1;
            }

            uint32_t a = h[0], b = h[1], c = h[2], d = h[3];
            uint32_t e = h[4], f = h[5], g = h[6], hh = h[7];
            for (int i = 0; i < 64; ++i)
            {
                uint32_t s1 = RotR(e, 6) ^ RotR(e, 11) ^ RotR(e, 25);
                uint32_t ch = (e & f) ^ ((~e) & g);
                uint32_t temp1 = hh + s1 + ch + k[i] + w[i];
                uint32_t s0 = RotR(a, 2) ^ RotR(a, 13) ^ RotR(a, 22);
                uint32_t maj = (a & b) ^ (a & c) ^ (b & c);
                uint32_t temp2 = s0 + maj;

                hh = g; g = f; f = e; e = d + temp1;
                d = c; c = b; b = a; a = temp1 + temp2;
            }
            h[0] += a; h[1] += b; h[2] += c; h[3] += d;
            h[4] += e; h[5] += f; h[6] += g; h[7] += hh;
        }

        static char const* hex = "0123456789abcdef";
        std::string out;
        out.reserve(64);
        for (int i = 0; i < 8; ++i)
            for (int shift = 28; shift >= 0; shift -= 4)
                out.push_back(hex[(h[i] >> shift) & 0xF]);
        return out;
    }

    std::string RandomHex(size_t byteCount)
    {
        std::random_device rd;
        static char const* hex = "0123456789abcdef";
        std::string out;
        out.reserve(byteCount * 2);
        for (size_t i = 0; i < byteCount; ++i)
        {
            unsigned int v = rd() & 0xFFU;
            out.push_back(hex[(v >> 4) & 0xF]);
            out.push_back(hex[v & 0xF]);
        }
        return out;
    }

    bool Caller::IsAdmin() const
    {
        return CallerHasScope(*this, "admin");
    }

    void EnsureBootstrapAdminKey()
    {
        Settings s = GetSettings();
        if (!s.token.empty())
            return; // 已显式配置兼容管理员令牌

        uint64_t const now = NowMs();
        {
            std::lock_guard<std::mutex> lock(g_cacheMutex);
            if (now - g_lastBootstrapCheckMs < 60000)
                return;
            g_lastBootstrapCheckMs = now;
        }

        bool hasAnyKey = false;
        bool queryOk = false;
        if (QueryResult r = CharacterDatabase.Query("SELECT COUNT(*) FROM `world_mcp_agent_key` WHERE `enabled` = 1"))
        {
            queryOk = true;
            hasAnyKey = (r->Fetch()[0].Get<uint64>() > 0);
        }

        std::string newToken;
        std::string newHash;
        //By leewheel 20261226 修复：Execute 为异步入队、CommitTransaction 同理，写后立即同步 Query 会读不到；
        //必须用同步 DirectExecute，并保证令牌文件真实落盘成功（写失败回滚哈希行供下一拍重试）
        if (queryOk && !hasAnyKey)
        {
            std::error_code ec;
            std::filesystem::create_directories(LogsDir(), ec);

            newToken = RandomHex(32);
            newHash = Sha256Hex(newToken);
            CharacterDatabase.DirectExecute(
                "INSERT IGNORE INTO `world_mcp_agent_key` (`key_hash`, `agent_id`, `label`, `scopes`, `enabled`, `rate_per_min`, `created_at`) "
                "VALUES ('" + newHash + "', 'bootstrap-admin', 'initial-bootstrap', '*', 1, 600, UNIX_TIMESTAMP())");
            // 确认真的落库成功
            if (QueryResult chk = CharacterDatabase.Query(
                    "SELECT COUNT(*) FROM `world_mcp_agent_key` WHERE `key_hash` = '" + newHash + "'"))
            {
                if (chk->Fetch()[0].Get<uint64>() == 0)
                    newToken.clear();
            }
            else
                newToken.clear();
        }
        else if (!queryOk)
        {
            // 表还没迁移出来时仍保证 MCP 有鉴权可用：生成内存临时管理员令牌并落本地文件
            newToken = RandomHex(32);
            newHash = Sha256Hex(newToken);
            {
                std::lock_guard<std::mutex> lock(g_cacheMutex);
                g_runtimeFallbackHash = newHash;
            }
        }

        if (!newToken.empty())
        {
            std::string dir = LogsDir();
            std::error_code ec;
            std::filesystem::create_directories(dir, ec);
            std::string path = dir;
            if (!path.empty() && path.back() != '/' && path.back() != '\\')
                path.push_back('/');
            path += "world-mcp-bootstrap.token";
            bool written = false;
            {
                std::ofstream out(path, std::ios::binary | std::ios::trunc);
                if (out)
                {
                    out << newToken << "\n";
                    out.flush();
                    written = out.good();
                }
            }
            if (written)
                LOG_INFO(LogCat, "worldserver MCP 已启用强制鉴权并生成初始管理员令牌，令牌文件：{}（请妥善保管，发给第一个接入的 Agent）", path);
            else
            {
                // 明文令牌无法事后从哈希还原：若落盘失败则回滚刚插入的数据库行，下一拍（60 秒节流后）自动重新生成
                LOG_ERROR(LogCat, "worldserver MCP 初始令牌文件写入失败：{}，已回滚对应密钥行以便下轮重试", path);
                if (queryOk)
                    CharacterDatabase.DirectExecute("DELETE FROM `world_mcp_agent_key` WHERE `key_hash` = '" + newHash + "' AND `agent_id` = 'bootstrap-admin'");
                std::lock_guard<std::mutex> lock(g_cacheMutex);
                if (g_runtimeFallbackHash == newHash)
                    g_runtimeFallbackHash.clear();
            }
        }
        //End By leewheel
        else if (!queryOk)
        {
            LOG_ERROR(LogCat, "worldserver MCP 未找到 world_mcp_agent_key 表（迁移可能尚未应用），请检查迁移 SQL 或配置 WorldMcp.Token");
        }
    }

    void InvalidateKeyCache(std::string const& keyHash)
    {
        std::lock_guard<std::mutex> lock(g_cacheMutex);
        if (keyHash.empty())
            g_keyCache.clear();
        else
            g_keyCache.erase(keyHash);
    }

    bool Authenticate(IncomingRequest const& request, Caller& out, std::string& error)
    {
        std::string token;
        if (!request.tokenHeader.empty())
            token = std::string(TrimView(request.tokenHeader));
        else if (!request.authorization.empty())
        {
            std::string_view auth = TrimView(request.authorization);
            if (StartsIgnoreCase(auth, "bearer "))
                token = std::string(TrimView(auth.substr(7)));
            else
                token = std::string(auth);
        }

        if (token.empty())
        {
            error = "未授权：请通过 Authorization: Bearer <API Key> 或 X-Mcp-Token 请求头提供令牌";
            return false;
        }

        Settings const settings = GetSettings();
        if (!settings.token.empty() && ConstantTimeEqual(token, settings.token))
        {
            out.agentId = "bootstrap-admin";
            out.keyHash = Sha256Hex(token);
            out.scopes = "*";
            out.ratePerMin = 600;
            return true;
        }

        std::string const hash = Sha256Hex(token);
        uint64_t const now = NowMs();
        {
            std::lock_guard<std::mutex> lock(g_cacheMutex);
            if (!g_runtimeFallbackHash.empty() && hash == g_runtimeFallbackHash)
            {
                out.agentId = "bootstrap-admin";
                out.keyHash = hash;
                out.scopes = "*";
                out.ratePerMin = 600;
                return true;
            }

            auto it = g_keyCache.find(hash);
            if (it != g_keyCache.end())
            {
                uint64_t const ttl = it->second.valid ? 30000ULL : 5000ULL;
                if (now - it->second.loadedAtMs < ttl)
                {
                    if (!it->second.valid)
                    {
                        error = "未授权：令牌无效或已被吊销";
                        return false;
                    }
                    out = it->second.caller;
                    return true;
                }
            }
        }

        CachedKey entry;
        entry.loadedAtMs = now;
        if (QueryResult r = CharacterDatabase.Query(
                "SELECT `agent_id`, `scopes`, `rate_per_min` FROM `world_mcp_agent_key` "
                "WHERE `key_hash` = '" + hash + "' AND `enabled` = 1 LIMIT 1"))
        {
            Field* f = r->Fetch();
            entry.valid = true;
            entry.caller.agentId = f[0].Get<std::string>();
            entry.caller.scopes = f[1].Get<std::string>();
            entry.caller.ratePerMin = std::clamp<uint32_t>(f[2].Get<uint32>(), 10, 10000);
            entry.caller.keyHash = hash;
        }

        {
            std::lock_guard<std::mutex> lock(g_cacheMutex);
            g_keyCache[hash] = entry;
        }

        if (!entry.valid)
        {
            error = "未授权：令牌无效或已被吊销";
            return false;
        }

        out = entry.caller;
        return true;
    }

    bool CallerHasScope(Caller const& caller, std::string const& scope)
    {
        for (std::string const& s : SplitScopes(caller.scopes))
        {
            if (s == "*" || s == "admin" || s == scope)
                return true;
        }
        return false;
    }

    bool IsToolVisible(Caller const& caller, std::string const& toolName)
    {
        if (caller.IsAdmin())
            return true;
        if (IsObserveTool(toolName))
            return CallerHasScope(caller, "observe");
        if (toolName == "feedback_poll")
            return CallerHasScope(caller, "feedback:read") || CallerHasScope(caller, "feedback:work");
        if (toolName == "feedback_get" || toolName == "feedback_stats")
            return CallerHasScope(caller, "feedback:read") || CallerHasScope(caller, "feedback:work");
        if (toolName == "repair_preflight")
            return CallerHasScope(caller, "feedback:work") || CallerHasScope(caller, "repair:live") || CallerHasScope(caller, "repair:offline");
        if (toolName == "repair_complete")
            return CallerHasScope(caller, "feedback:work") || CallerHasScope(caller, "repair:live") || CallerHasScope(caller, "repair:offline");
        if (toolName == "agent_key_issue" || toolName == "agent_key_revoke" ||
            toolName == "agent_list" || toolName == "feedback_reopen" || toolName == "feedback_create_manual")
            return false;

        std::string singleScope;
        if (toolName == "feedback_claim" || toolName == "feedback_heartbeat" || toolName == "feedback_reply" ||
            toolName == "feedback_transition" || toolName == "agent_register")
            singleScope = "feedback:work";
        else if (toolName == "repair_grant_item")
            singleScope = "repair:live";
        else if (toolName == "offline_repair_permit" || toolName == "offline_repair_execute")
            singleScope = "repair:offline";
        else if (toolName == "repair_submit_artifact")
            singleScope = "artifact:submit";
        else if (toolName == "sql_query")
            singleScope = "sql:readonly";
        else if (toolName == "broadcast" || toolName == "console_command")
            singleScope = "ops:write";
        else if (IsBotTool(toolName))
            singleScope = "bot:manage";
        else
            return false;
        return CallerHasScope(caller, singleScope);
    }

    bool IsToolCallAllowed(Caller const& caller, std::string const& toolName, Json const& args, std::string& denyReason)
    {
        if (IsToolVisible(caller, toolName))
        {
            if (toolName == "feedback_poll" && args.GetBool("claim", false) && !caller.IsAdmin() && !CallerHasScope(caller, "feedback:work"))
            {
                denyReason = "权限不足：feedback_poll 使用 claim=true 需要 feedback:work 权限";
                return false;
            }
            return true;
        }
        denyReason = "权限不足：当前 API Key 的 scopes 不包含调用工具 " + toolName + " 所需的权限";
        return false;
    }

    bool CheckRateLimit(Caller const& caller)
    {
        uint64_t const nowSec = static_cast<uint64_t>(
            std::chrono::duration_cast<std::chrono::seconds>(std::chrono::system_clock::now().time_since_epoch()).count());
        uint32_t const maxPerMin = caller.ratePerMin == 0 ? 120 : caller.ratePerMin;
        std::lock_guard<std::mutex> lock(g_rateMutex);
        RateBucket& b = g_rateBuckets[caller.keyHash.empty() ? caller.agentId : caller.keyHash];
        if (b.windowStartSec == 0 || nowSec >= b.windowStartSec + 60)
        {
            b.windowStartSec = nowSec;
            b.count = 0;
        }
        if (b.count >= maxPerMin)
            return false;
        ++b.count;
        return true;
    }

    void QueueAsyncSql(std::string sql)
    {
        std::lock_guard<std::mutex> lock(g_sqlQueueMutex);
        if (g_asyncSqlQueue.size() < 20000)
            g_asyncSqlQueue.push_back(std::move(sql));
    }

    void RecordAudit(Caller const& caller, std::string const& tool, uint64_t ticketId, bool ok, uint32_t durationMs, std::string const& summary)
    {
        QueueAsyncSql(
            "INSERT INTO `world_mcp_audit_log` (`agent_id`, `tool_name`, `ticket_id`, `ok`, `duration_ms`, `summary`, `created_at`) VALUES ('" +
            EscapeSqlLocal(caller.agentId) + "', '" + EscapeSqlLocal(tool) + "', " + std::to_string(ticketId) + ", " +
            (ok ? "1" : "0") + ", " + std::to_string(durationMs) + ", '" + EscapeSqlLocal(summary.substr(0, 300)) + "', UNIX_TIMESTAMP())");
    }

    void FlushAsyncSql(uint32_t maxStatements)
    {
        while (maxStatements-- > 0)
        {
            std::string sql;
            {
                std::lock_guard<std::mutex> lock(g_sqlQueueMutex);
                if (g_asyncSqlQueue.empty())
                    return;
                sql = std::move(g_asyncSqlQueue.front());
                g_asyncSqlQueue.pop_front();
            }
            CharacterDatabase.Execute(sql);
        }
    }
}
