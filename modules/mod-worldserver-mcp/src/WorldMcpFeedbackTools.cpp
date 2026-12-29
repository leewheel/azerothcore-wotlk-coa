#include "WorldMcpExt.h"
#include "WorldMcpAssistant.h"
#include "WorldMcpRuntime.h"

#include "DatabaseEnv.h"
#include "Log.h"
#include "QueryResult.h"

#include <algorithm>
#include <cctype>
#include <chrono>
#include <cstdlib>
#include <set>
#include <unordered_map>

//By leewheel 20261226 小助手反馈工作流 MCP 工具与 Agent Key 管理工具实现
//End By leewheel
namespace WorldMcp
{
    namespace
    {
        uint64_t ReadU64(Json const& args, char const* key, uint64_t def = 0)
        {
            Json const* v = args.Find(key);
            if (!v || v->IsNull())
                return def;
            int64_t const n = v->AsInt(def);
            return n < 0 ? def : static_cast<uint64_t>(n);
        }

        std::string Esc(std::string const& s)
        {
            return Assistant::EscapeSql(s);
        }

        std::string FStr(Field const& f)
        {
            return f.IsNull() ? std::string() : f.Get<std::string>();
        }

        int64_t FI64(Field const& f)
        {
            if (f.IsNull())
                return 0;
            std::string const s = f.Get<std::string>();
            return s.empty() ? 0 : std::strtoll(s.c_str(), nullptr, 10);
        }

        std::string TruncateUtf8(std::string const& s, size_t maxBytes)
        {
            if (s.size() <= maxBytes)
                return s;
            size_t pos = maxBytes;
            while (pos > 0 && (static_cast<unsigned char>(s[pos]) & 0xC0) == 0x80)
                --pos;
            return s.substr(0, pos);
        }

        bool IsValidStateName(std::string const& s)
        {
            static std::set<std::string> const valid = {
                "pending", "claimed", "investigating", "waiting_player_logout", "ready_to_fix",
                "fixing_now", "fixing_offline", "awaiting_maintenance", "awaiting_deploy",
                "resolved", "recorded", "duplicate", "rejected", "aborted_player_online",
                "needs_human", "reopened"
            };
            return valid.count(s) > 0;
        }

        bool IsTerminalState(std::string const& s)
        {
            return s == "resolved" || s == "recorded" || s == "rejected" || s == "duplicate";
        }

        bool IsLegalTransition(std::string const& from, std::string const& to)
        {
            if (to == "ready_to_fix")
                return false; // 只能由服务端离线双确认后自动推进
            static std::unordered_map<std::string, std::vector<std::string>> const map =
            {
                { "pending", { "claimed", "needs_human", "rejected", "duplicate" } },
                { "claimed", { "investigating", "pending", "needs_human" } },
                { "investigating", { "waiting_player_logout", "fixing_now", "awaiting_maintenance", "awaiting_deploy", "resolved", "recorded", "rejected", "duplicate", "needs_human", "claimed" } },
                { "waiting_player_logout", { "investigating", "needs_human" } },
                { "fixing_now", { "resolved", "investigating", "awaiting_maintenance", "awaiting_deploy" } },
                { "fixing_offline", { "resolved", "aborted_player_online", "investigating" } },
                { "aborted_player_online", { "investigating", "needs_human" } },
                { "awaiting_maintenance", { "awaiting_deploy", "resolved", "investigating" } },
                { "awaiting_deploy", { "resolved", "awaiting_maintenance" } },
                { "reopened", { "pending", "investigating" } }
            };
            auto it = map.find(from);
            if (it == map.end())
                return false;
            auto const& allowed = it->second;
            return std::find(allowed.begin(), allowed.end(), to) != allowed.end();
        }

        Json TicketBriefJson(Field* f)
        {
            Json j = Json::Object();
            j.Set("id", FI64(f[0]));
            j.Set("charGuid", FI64(f[1]));
            j.Set("playerName", FStr(f[2]));
            j.Set("category", FStr(f[3]));
            j.Set("cleanText", FStr(f[4]));
            j.Set("state", FStr(f[5]));
            j.Set("fixTiming", FStr(f[6]));
            j.Set("leaseOwner", FStr(f[7]));
            j.Set("leaseExpiresAt", FI64(f[8]));
            j.Set("occurrenceCount", FI64(f[9]));
            j.Set("linkedReportCount", FI64(f[10]));
            j.Set("canonicalId", FI64(f[11]));
            j.Set("fixSummary", FStr(f[12]));
            j.Set("createdAt", FI64(f[13]));
            j.Set("updatedAt", FI64(f[14]));
            return j;
        }

        // 原子条件更新认领一张工单；成功后返回 true
        bool TryClaimOne(uint64_t id, Caller const& caller, uint32_t leaseSeconds, uint64_t& outLeaseUntil)
        {
            uint64_t const nowSec = NowUnixSec();
            uint64_t const until = nowSec + leaseSeconds;
            std::string const agentEsc = Esc(caller.agentId);

            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `state` = 'claimed', `lease_owner` = '" + agentEsc + "', "
                "`lease_expires_at` = " + std::to_string(until) + ", `claim_attempts` = `claim_attempts` + 1, `updated_at` = UNIX_TIMESTAMP() "
                "WHERE `id` = " + std::to_string(id) + " AND (`state` = 'pending' OR (`state` = 'claimed' AND `lease_expires_at` < UNIX_TIMESTAMP()))");

            if (QueryResult chk = CharacterDatabase.Query(
                    "SELECT `state`, `lease_owner`, `lease_expires_at` FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(id) + " LIMIT 1"))
            {
                Field* f = chk->Fetch();
                if (FStr(f[0]) == "claimed" && FStr(f[1]) == caller.agentId && static_cast<uint64_t>(FI64(f[2])) == until)
                {
                    outLeaseUntil = until;
                    return true;
                }
            }
            return false;
        }

        Json ReadFullTicketJson(uint64_t id)
        {
            QueryResult q = CharacterDatabase.Query(
                "SELECT `id`, `uuid`, `char_guid`, `player_name`, `account_id`, `category`, `raw_text`, `clean_text`, `context_json`, "
                "`state`, `fix_timing`, `waiting_player_guids`, `ready_at`, `lease_owner`, `lease_expires_at`, `claim_attempts`, "
                "`occurrence_count`, `linked_report_count`, `canonical_id`, `fix_summary`, `internal_note`, `artifact_json`, `verify_json`, "
                "`created_at`, `updated_at`, `resolved_at`, `realm_id`, `realm_name` FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(id) + " LIMIT 1");
            if (!q)
                return Json();
            Field* f = q->Fetch();
            Json j = Json::Object();
            j.Set("id", FI64(f[0]));
            j.Set("uuid", FStr(f[1]));
            j.Set("charGuid", FI64(f[2]));
            j.Set("playerName", FStr(f[3]));
            j.Set("accountId", FI64(f[4]));
            j.Set("category", FStr(f[5]));
            j.Set("rawText", FStr(f[6]));
            j.Set("cleanText", FStr(f[7]));
            Json ctx;
            std::string perr;
            std::string const ctxRaw = FStr(f[8]);
            if (!Json::Parse(ctxRaw, ctx, perr) || !ctx.IsObject())
            {
                ctx = Json::Object();
                ctx.Set("rawContextText", TruncateUtf8(ctxRaw, 1000));
            }
            j.Set("context", std::move(ctx));
            j.Set("state", FStr(f[9]));
            j.Set("fixTiming", FStr(f[10]));
            j.Set("waitingPlayerGuids", FStr(f[11]));
            j.Set("readyAt", FI64(f[12]));
            j.Set("leaseOwner", FStr(f[13]));
            j.Set("leaseExpiresAt", FI64(f[14]));
            j.Set("claimAttempts", FI64(f[15]));
            j.Set("occurrenceCount", FI64(f[16]));
            j.Set("linkedReportCount", FI64(f[17]));
            j.Set("canonicalId", FI64(f[18]));
            j.Set("fixSummary", FStr(f[19]));
            j.Set("internalNote", FStr(f[20]));
            j.Set("artifactJson", FStr(f[21]));
            j.Set("verifyJson", FStr(f[22]));
            j.Set("createdAt", FI64(f[23]));
            j.Set("updatedAt", FI64(f[24]));
            j.Set("resolvedAt", FI64(f[25]));
            j.Set("realmId", FI64(f[26]));
            j.Set("realmName", FStr(f[27]));
            return j;
        }

        // 校验回调地址是否为本机回环/内网地址，防 SSRF
        bool IsAllowedWebhookUrl(std::string const& url)
        {
            if (url.rfind("http://", 0) != 0 || url.size() > 240)
                return false;
            std::string hostPort = url.substr(7);
            size_t const slash = hostPort.find('/');
            if (slash != std::string::npos)
                hostPort = hostPort.substr(0, slash);
            std::string host = hostPort;
            size_t colon = hostPort.find(':');
            if (colon != std::string::npos)
                host = hostPort.substr(0, colon);
            if (host == "127.0.0.1" || host == "localhost" || host.rfind("127.", 0) == 0 ||
                host.rfind("192.168.", 0) == 0 || host.rfind("10.", 0) == 0)
                return true;
            if (host.rfind("172.", 0) == 0)
            {
                std::string rest = host.substr(4);
                int const sub = std::atoi(rest.c_str());
                return sub >= 16 && sub <= 31;
            }
            return false;
        }

        void TouchMcpAgentHeartbeat(Caller const& caller)
        {
            QueueAsyncSql(
                "INSERT INTO `world_mcp_agent` (`agent_id`, `scopes`, `status`, `last_seen_at`) VALUES ('" + Esc(caller.agentId) + "', '" +
                Esc(TruncateUtf8(caller.scopes, 240)) + "', 'online', UNIX_TIMESTAMP()) ON DUPLICATE KEY UPDATE `status` = 'online', `last_seen_at` = UNIX_TIMESTAMP()");
        }

        // ---------------------------------------------------------------- 各工具实现

        Json ToolAgentRegister(Json const& args, Caller const& caller)
        {
            std::string const name = TruncateUtf8(args.GetString("name", caller.agentId), 64);
            std::string const clientInfo = TruncateUtf8(args.GetString("clientInfo", ""), 250);
            Json const* whArg = args.Find("webhookUrl");
            bool const hasWh = whArg && whArg->IsString();
            std::string const webhookUrl = hasWh ? whArg->AsString() : "";
            if (hasWh && !webhookUrl.empty() && !IsAllowedWebhookUrl(webhookUrl))
                throw McpToolError("webhookUrl 仅允许本机回环或内网 http:// 地址（如 http://127.0.0.1:端口/路径），防 SSRF");

            std::string sql =
                "INSERT INTO `world_mcp_agent` (`agent_id`, `name`, `client_info`, `scopes`, `status`, `last_seen_at`) VALUES ('" +
                Esc(caller.agentId) + "', '" + Esc(name) + "', '" + Esc(clientInfo) + "', '" + Esc(TruncateUtf8(caller.scopes, 240)) +
                "', 'online', UNIX_TIMESTAMP()) ON DUPLICATE KEY UPDATE `name` = VALUES(`name`), `client_info` = VALUES(`client_info`), "
                "`scopes` = VALUES(`scopes`), `status` = 'online', `last_seen_at` = UNIX_TIMESTAMP()";
            if (hasWh)
                sql += ", `webhook_url` = '" + Esc(webhookUrl) + "'";
            CharacterDatabase.DirectExecute(sql);

            Json out = Json::Object();
            out.Set("agentId", caller.agentId);
            out.Set("scopes", caller.scopes);
            out.Set("isAdmin", caller.IsAdmin());
            out.Set("suggestedPollIntervalSec", 3);
            out.Set("serverTime", static_cast<int64_t>(NowUnixSec()));
            out.Set("defaultLeaseSeconds", static_cast<int64_t>(GetSettings().claimLeaseSeconds));
            return out;
        }

        Json ToolFeedbackPoll(Json const& args, Caller const& caller)
        {
            TouchMcpAgentHeartbeat(caller);
            uint64_t const limit = std::clamp<uint64_t>(ReadU64(args, "limit", 20), 1, 100);
            uint64_t const afterId = ReadU64(args, "afterId", 0);
            bool const claim = args.GetBool("claim", false);
            bool const includeContext = args.GetBool("includeContext", claim);
            uint32_t const leaseSeconds = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(args, "leaseSeconds", GetSettings().claimLeaseSeconds), 60, 1800));

            std::string statesSql;
            Json const* statesArg = args.Find("states");
            if (statesArg && statesArg->IsArray() && !statesArg->Items().empty())
            {
                for (Json const& s : statesArg->Items())
                {
                    std::string const st = s.AsString();
                    if (!IsValidStateName(st))
                        throw McpToolError("非法状态名：" + st);
                    if (!statesSql.empty())
                        statesSql += ", ";
                    statesSql += "'" + st + "'";
                }
            }
            else
                statesSql = "'pending'";

            std::string where = "`id` > " + std::to_string(afterId) + " AND `state` IN (" + statesSql + ")";
            std::string const cat = args.GetString("category", "");
            if (!cat.empty() && cat.size() <= 32)
                where += " AND `category` = '" + Esc(cat) + "'";

            QueryResult r = CharacterDatabase.Query(
                "SELECT `id`, `char_guid`, `player_name`, `category`, `clean_text`, `state`, `fix_timing`, `lease_owner`, "
                "`lease_expires_at`, `occurrence_count`, `linked_report_count`, `canonical_id`, `fix_summary`, `created_at`, `updated_at` "
                "FROM `world_mcp_feedback` WHERE " + where + " ORDER BY `id` ASC LIMIT " + std::to_string(limit * (claim ? 2 : 1)));

            Json tickets = Json::Array();
            uint64_t maxSeenId = afterId;
            size_t returned = 0;
            if (r)
            {
                do
                {
                    Field* f = r->Fetch();
                    uint64_t const id = static_cast<uint64_t>(FI64(f[0]));
                    maxSeenId = std::max(maxSeenId, id);
                    if (returned >= limit)
                        continue;
                    Json brief = TicketBriefJson(f);
                    if (claim)
                    {
                        uint64_t leaseUntil = 0;
                        if (!TryClaimOne(id, caller, leaseSeconds, leaseUntil))
                            continue;
                        brief.Set("state", "claimed");
                        brief.Set("leaseOwner", caller.agentId);
                        brief.Set("leaseExpiresAt", static_cast<int64_t>(leaseUntil));
                    }
                    if (includeContext)
                    {
                        Json full = ReadFullTicketJson(id);
                        if (full.IsNull())
                            continue;
                        tickets.Push(std::move(full));
                    }
                    else
                        tickets.Push(std::move(brief));
                    ++returned;
                } while (r->NextRow());
            }

            Json out = Json::Object();
            out.Set("tickets", std::move(tickets));
            out.Set("count", static_cast<int64_t>(returned));
            out.Set("nextAfterId", static_cast<int64_t>(maxSeenId));
            out.Set("claimedBy", claim ? Json(caller.agentId) : Json());
            return out;
        }

        Json ToolFeedbackClaim(Json const& args, Caller const& caller)
        {
            TouchMcpAgentHeartbeat(caller);
            auto ids = ReadUIntArray(args, "ids", 20);
            if (ids.empty())
                throw McpToolError("ids 不能为空（单次最多 20 个工单号）");
            uint32_t const leaseSeconds = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(args, "leaseSeconds", GetSettings().claimLeaseSeconds), 60, 1800));

            Json claimed = Json::Array();
            Json missed = Json::Array();
            for (uint32_t rawId : ids)
            {
                uint64_t const id = rawId;
                uint64_t leaseUntil = 0;
                if (TryClaimOne(id, caller, leaseSeconds, leaseUntil))
                {
                    Json full = ReadFullTicketJson(id);
                    if (!full.IsNull())
                        claimed.Push(std::move(full));
                }
                else
                {
                    TicketInfo info;
                    Json m = Json::Object();
                    m.Set("id", static_cast<int64_t>(id));
                    if (LoadTicketInfo(id, info))
                    {
                        m.Set("reason", info.state == "claimed" ? "已被其它 Agent 认领或租约未到期" : "当前状态不可认领（state=" + info.state + "）");
                        m.Set("state", info.state);
                        m.Set("leaseOwner", info.leaseOwner);
                    }
                    else
                        m.Set("reason", "工单不存在");
                    missed.Push(std::move(m));
                }
            }

            Json out = Json::Object();
            out.Set("claimed", std::move(claimed));
            out.Set("missed", std::move(missed));
            return out;
        }

        Json ToolFeedbackGet(Json const& args, Caller const& /*caller*/)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            if (!id)
                throw McpToolError("需要提供有效的工单 id");
            Json out = ReadFullTicketJson(id);
            if (out.IsNull())
                throw McpToolError("工单不存在：" + std::to_string(id));

            if (args.GetBool("includeEvents", true))
            {
                Json events = Json::Array();
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `id`, `actor`, `event_type`, `public_detail`, `internal_detail`, `created_at` FROM `world_mcp_event` "
                        "WHERE `ticket_id` = " + std::to_string(id) + " ORDER BY `id` DESC LIMIT 50"))
                    do
                    {
                        Field* f = r->Fetch();
                        Json e = Json::Object();
                        e.Set("id", FI64(f[0]));
                        e.Set("actor", FStr(f[1]));
                        e.Set("eventType", FStr(f[2]));
                        e.Set("publicDetail", FStr(f[3]));
                        e.Set("internalDetail", FStr(f[4]));
                        e.Set("createdAt", FI64(f[5]));
                        events.Push(std::move(e));
                    } while (r->NextRow());
                out.Set("events", std::move(events));
            }
            return out;
        }

        Json ToolFeedbackHeartbeat(Json const& args, Caller const& caller)
        {
            TouchMcpAgentHeartbeat(caller);
            auto ids = ReadUIntArray(args, "ids", 100);
            if (ids.empty())
                throw McpToolError("ids 不能为空");
            uint32_t const leaseSeconds = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(args, "leaseSeconds", GetSettings().claimLeaseSeconds), 60, 1800));

            std::string idList;
            for (uint32_t v : ids)
                idList += (idList.empty() ? "" : ",") + std::to_string(v);
            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `lease_expires_at` = UNIX_TIMESTAMP() + " + std::to_string(leaseSeconds) +
                ", `updated_at` = UNIX_TIMESTAMP() WHERE `lease_owner` = '" + Esc(caller.agentId) + "' AND `id` IN (" + idList + ")");

            Json stillOwned = Json::Array();
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `id` FROM `world_mcp_feedback` WHERE `lease_owner` = '" + Esc(caller.agentId) + "' AND `id` IN (" + idList + ")"))
                do
                {
                    stillOwned.Push(static_cast<int64_t>((*r)[0].Get<uint64>()));
                } while (r->NextRow());

            Json out = Json::Object();
            out.Set("stillOwnedIds", std::move(stillOwned));
            return out;
        }

        Json ToolFeedbackReply(Json const& args, Caller const& caller)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);

            //By leewheel 20261228 放宽游戏内回复截断上限（原180字节中文约55字即被截断）；前缀12字节+内部余量总计≤255字节客户端上限
            std::string text = TruncateUtf8(args.GetString("text", ""), 236);
            //End By leewheel
            if (text.empty())
                throw McpToolError("text 不能为空");
            bool const pub = args.GetBool("public", true);

            Assistant::DeliverTextToPlayer(t.charGuid, id, text);
            InsertTicketEvent(id, "agent:" + caller.agentId, "agent_reply",
                pub ? ("[小助手] " + text) : "小助手留下了一条内部处理备注",
                text);

            Json out = Json::Object();
            out.Set("id", static_cast<int64_t>(id));
            out.Set("sent", true);
            out.Set("deliveryNote", "玩家在线则立即收到系统消息；离线则登记为下次登录自动送达");
            return out;
        }

        Json ToolFeedbackTransition(Json const& args, Caller const& caller)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);

            std::string const to = args.GetString("state", "");
            if (!IsValidStateName(to))
                throw McpToolError("未知目标状态：" + to);
            if (to == "ready_to_fix")
                throw McpToolError("ready_to_fix 只能由服务端在确认相关玩家离线后自动推进，Agent 请把状态改为 waiting_player_logout 并提交等待下线名单");
            if (!IsLegalTransition(t.state, to))
                throw McpToolError("不允许从状态 " + t.state + " 直接变更为 " + to);

            std::string const fixTiming = args.GetString("fixTiming", "");
            std::string fixSummary = TruncateUtf8(args.GetString("fixSummary", ""), 450);
            std::string const internalNote = TruncateUtf8(args.GetString("internalNote", ""), 1500);
            uint64_t const canonicalId = ReadU64(args, "canonicalId", t.canonicalId);
            std::string publicDetail = TruncateUtf8(args.GetString("publicDetail", ""), 400);
            bool const notifyPlayer = args.GetBool("notifyPlayer", true);

            std::string waitingGuidsSql = "'" + Esc(t.waitingGuids) + "'";
            std::string waitingGuidsPlain = t.waitingGuids;
            if (to == "waiting_player_logout" || args.Find("waitingPlayerGuids") != nullptr)
            {
                auto guids = ReadUIntArray(args, "waitingPlayerGuids", 50);
                if (to == "waiting_player_logout" && std::find(guids.begin(), guids.end(), t.charGuid) == guids.end())
                    guids.push_back(t.charGuid);
                if (to == "waiting_player_logout" && guids.empty())
                    throw McpToolError("进入 waiting_player_logout 必须提供非空 waitingPlayerGuids（至少需要包含反馈玩家）");
                waitingGuidsPlain.clear();
                for (uint32_t g : guids)
                    waitingGuidsPlain += (waitingGuidsPlain.empty() ? "" : ",") + std::to_string(g);
                waitingGuidsSql = "'" + waitingGuidsPlain + "'";
            }

            if (publicDetail.empty())
                publicDetail = !fixSummary.empty() ? fixSummary : "状态更新为 " + to;

            std::string setSql =
                "`state` = '" + to + "', `updated_at` = UNIX_TIMESTAMP(), `waiting_player_guids` = " + waitingGuidsSql +
                ", `fix_timing` = '" + Esc(fixTiming.empty() ? t.fixTiming : fixTiming) + "'";
            if (args.Find("fixSummary") != nullptr)
                setSql += ", `fix_summary` = '" + Esc(fixSummary) + "'";
            if (!internalNote.empty())
                setSql += ", `internal_note` = '" + Esc(internalNote) + "'";
            setSql += ", `canonical_id` = " + std::to_string(canonicalId);
            if (IsTerminalState(to))
                setSql += ", `resolved_at` = UNIX_TIMESTAMP(), `lease_owner` = '', `lease_expires_at` = 0";
            if (to == "needs_human")
                setSql += ", `lease_owner` = '', `lease_expires_at` = 0";

            CharacterDatabase.DirectExecute("UPDATE `world_mcp_feedback` SET " + setSql + " WHERE `id` = " + std::to_string(id));
            InsertTicketEvent(id, "agent:" + caller.agentId, "state_change", publicDetail, "由 " + t.state + " 变更为 " + to);

            if (to == "waiting_player_logout")
                Assistant::SendModuleMsgAsync(t.charGuid, 1007, id, "", 0, "", 1);
            else if (IsTerminalState(to) && notifyPlayer && !fixSummary.empty())
                Assistant::DeliverTextToPlayer(t.charGuid, id, "你反馈的 #" + std::to_string(id) + " 已有处理结果：" + fixSummary + "。感谢你的反馈！");

            Json out = Json::Object();
            out.Set("id", static_cast<int64_t>(id));
            out.Set("from", t.state);
            out.Set("to", to);
            out.Set("changed", true);
            return out;
        }

        Json ToolFeedbackStats(Json const& /*args*/, Caller const& /*caller*/)
        {
            Json states = Json::Object();
            if (QueryResult r = CharacterDatabase.Query("SELECT `state`, COUNT(*) FROM `world_mcp_feedback` GROUP BY `state`"))
                do
                {
                    Field* f = r->Fetch();
                    states.Set(FStr(f[0]), static_cast<int64_t>(FI64(f[1])));
                } while (r->NextRow());

            int64_t oldestPendingSec = 0;
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT COALESCE(UNIX_TIMESTAMP() - MIN(`created_at`), 0) FROM `world_mcp_feedback` WHERE `state` = 'pending'"))
                oldestPendingSec = FI64(r->Fetch()[0]);

            Json agents = Json::Array();
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `agent_id`, `name`, `last_seen_at`, `webhook_url` <> '' FROM `world_mcp_agent` ORDER BY `last_seen_at` DESC LIMIT 50"))
                do
                {
                    Field* f = r->Fetch();
                    Json a = Json::Object();
                    a.Set("agentId", FStr(f[0]));
                    a.Set("name", FStr(f[1]));
                    a.Set("lastSeenAt", FI64(f[2]));
                    a.Set("recentlyActive", (NowUnixSec() - static_cast<uint64_t>(FI64(f[2]))) <= 60);
                    a.Set("hasWebhook", FI64(f[3]) != 0);
                    agents.Push(std::move(a));
                } while (r->NextRow());

            Json out = Json::Object();
            out.Set("states", std::move(states));
            out.Set("oldestPendingSeconds", oldestPendingSec);
            out.Set("agents", std::move(agents));
            out.Set("realmId", static_cast<int64_t>(RealmId()));
            out.Set("characterDbPort", CharacterDbPort());
            return out;
        }

        Json ToolAgentKeyIssue(Json const& args, Caller const& /*caller*/)
        {
            std::string agentId = args.GetString("agentId", "");
            if (agentId.empty() || agentId.size() > 64)
                throw McpToolError("agentId 长度须为 1~64");
            for (char c : agentId)
                if (!(std::isalnum(static_cast<unsigned char>(c)) || c == '_' || c == '-'))
                    throw McpToolError("agentId 只允许字母、数字、下划线和短横线");

            std::string scopes = TruncateUtf8(args.GetString("scopes", "observe,feedback:read"), 240);
            uint32_t const ratePerMin = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(args, "ratePerMin", 120), 10, 5000));
            std::string const label = TruncateUtf8(args.GetString("label", ""), 60);

            std::string const plaintext = "wmk_" + RandomHex(24);
            std::string const hash = Sha256Hex(plaintext);
            CharacterDatabase.DirectExecute(
                "INSERT INTO `world_mcp_agent_key` (`key_hash`, `agent_id`, `label`, `scopes`, `enabled`, `rate_per_min`, `created_at`) VALUES ('" +
                hash + "', '" + Esc(agentId) + "', '" + Esc(label) + "', '" + Esc(scopes) + "', 1, " + std::to_string(ratePerMin) + ", UNIX_TIMESTAMP())");
            InvalidateKeyCache(hash);

            Json out = Json::Object();
            out.Set("agentId", agentId);
            out.Set("apiKey", plaintext);
            out.Set("scopes", scopes);
            out.Set("ratePerMin", static_cast<int64_t>(ratePerMin));
            out.Set("note", "明文 Key 仅此一次返回，请立即妥善保存；服务端只保存 SHA-256 哈希");
            return out;
        }

        Json ToolAgentKeyRevoke(Json const& args, Caller const& /*caller*/)
        {
            std::string const agentId = args.GetString("agentId", "");
            if (agentId.empty())
                throw McpToolError("需要提供要吊销的 agentId");
            bool const allowBootstrap = args.GetBool("allowBootstrap", false);
            if (agentId == "bootstrap-admin" && !allowBootstrap)
                throw McpToolError("拒绝吊销 bootstrap-admin（防止把管理员也锁在门外；确需吊销请显式传 allowBootstrap=true）");

            CharacterDatabase.DirectExecute("UPDATE `world_mcp_agent_key` SET `enabled` = 0 WHERE `agent_id` = '" + Esc(agentId) + "'");
            InvalidateKeyCache();
            Json out = Json::Object();
            out.Set("revokedAgentId", agentId);
            out.Set("done", true);
            return out;
        }

        Json ToolAgentList(Json const& /*args*/, Caller const& /*caller*/)
        {
            Json agents = Json::Array();
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `agent_id`, `name`, `client_info`, `scopes`, `last_seen_at` FROM `world_mcp_agent` ORDER BY `last_seen_at` DESC LIMIT 100"))
                do
                {
                    Field* f = r->Fetch();
                    Json a = Json::Object();
                    a.Set("agentId", FStr(f[0]));
                    a.Set("name", FStr(f[1]));
                    a.Set("clientInfo", FStr(f[2]));
                    a.Set("scopes", FStr(f[3]));
                    a.Set("lastSeenAt", FI64(f[4]));
                    agents.Push(std::move(a));
                } while (r->NextRow());
            Json out = Json::Object();
            out.Set("agents", std::move(agents));
            return out;
        }

        Json ToolFeedbackReopen(Json const& args, Caller const& caller)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            std::string const reason = TruncateUtf8(args.GetString("reason", "管理员重新打开排查"), 200);
            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `state` = 'pending', `lease_owner` = '', `lease_expires_at` = 0, `claim_attempts` = 0, `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " +
                std::to_string(id));
            InsertTicketEvent(id, "admin:" + caller.agentId, "reopen", reason, t.state);
            Json out = Json::Object();
            out.Set("id", static_cast<int64_t>(id));
            out.Set("reopened", true);
            return out;
        }

        Json ToolFeedbackCreateManual(Json const& args, Caller const& caller)
        {
            uint32_t const charGuid = static_cast<uint32_t>(ReadU64(args, "charGuid", 0));
            std::string const text = TruncateUtf8(args.GetString("text", ""), 240);
            if (!charGuid || text.empty())
                throw McpToolError("feedback_create_manual 需要提供非零 charGuid（在线角色）与 text");
            std::string err;
            if (!Assistant::SubmitForCharGuid(charGuid, text, "admin_manual", err))
                throw McpToolError(err);
            Json out = Json::Object();
            out.Set("queued", true);
            out.Set("charGuid", static_cast<int64_t>(charGuid));
            out.Set("hint", "请用 feedback_poll（或 states=['pending']）拉取最新工单，按 charGuid 匹配刚创建的工单号");
            (void)caller;
            return out;
        }
    }

    uint64_t NowUnixSec()
    {
        return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::seconds>(
            std::chrono::system_clock::now().time_since_epoch()).count());
    }

    Json ParseToolSchema(char const* text)
    {
        Json j;
        std::string err;
        if (!Json::Parse(text, j, err))
            throw McpToolError("内部工具 schema 解析失败：" + err);
        return j;
    }

    void RequireAssistantWriteAllowed()
    {
        if (!GetSettings().allowWrite)
            throw McpToolError("在线/离线修复写工具未开启：请将配置 WorldMcp.AllowWrite 设为 1（reload config 或重启后生效），并为对应 Agent Key 授予 repair scope");
        if (IsRepairWriteBlocked())
            throw McpToolError("当前 Characters 连接端口命中了配置的保护端口 WorldMcp.Assistant.ProtectedDbPort，拒绝执行修复写操作（只读与队列状态查询不受影响）");
    }

    bool LoadTicketInfo(uint64_t id, TicketInfo& out)
    {
        if (!id)
            return false;
        if (QueryResult r = CharacterDatabase.Query(
                "SELECT `id`, `uuid`, `char_guid`, `player_name`, `account_id`, `category`, `state`, `fix_timing`, `waiting_player_guids`, "
                "`lease_owner`, `lease_expires_at`, `claim_attempts`, `canonical_id`, `context_json`, `created_at` "
                "FROM `world_mcp_feedback` WHERE `id` = " + std::to_string(id) + " LIMIT 1"))
        {
            Field* f = r->Fetch();
            out.id = static_cast<uint64_t>(FI64(f[0]));
            out.uuid = FStr(f[1]);
            out.charGuid = static_cast<uint32_t>(FI64(f[2]));
            out.playerName = FStr(f[3]);
            out.accountId = static_cast<uint32_t>(FI64(f[4]));
            out.category = FStr(f[5]);
            out.state = FStr(f[6]);
            out.fixTiming = FStr(f[7]);
            out.waitingGuids = FStr(f[8]);
            out.leaseOwner = FStr(f[9]);
            out.leaseExpiresAt = static_cast<uint64_t>(FI64(f[10]));
            out.claimAttempts = static_cast<uint32_t>(FI64(f[11]));
            out.canonicalId = static_cast<uint64_t>(FI64(f[12]));
            out.contextJson = FStr(f[13]);
            out.createdAt = static_cast<uint32_t>(FI64(f[14]));
            return true;
        }
        return false;
    }

    void RequireLeaseOwner(TicketInfo const& t, Caller const& caller)
    {
        if (!caller.IsAdmin() && t.leaseOwner != caller.agentId)
            throw McpToolError("工单 #" + std::to_string(t.id) + " 不属于你当前租约持有（当前持有人=" +
                (t.leaseOwner.empty() ? "无" : t.leaseOwner) + "），请先通过 feedback_claim 认领");
        if (!caller.IsAdmin() && (t.state == "claimed" || t.state == "investigating") && t.leaseExpiresAt > 0 && t.leaseExpiresAt < NowUnixSec())
            throw McpToolError("你对该工单的认领租约已过期并被回收，请重新通过 feedback_claim 认领");
    }

    void InsertTicketEvent(uint64_t ticketId, std::string const& actor, std::string const& eventType, std::string const& publicDetail, std::string const& internalDetail)
    {
        CharacterDatabase.DirectExecute(
            "INSERT INTO `world_mcp_event` (`ticket_id`, `actor`, `event_type`, `public_detail`, `internal_detail`, `created_at`) VALUES (" +
            std::to_string(ticketId) + ", '" + Esc(actor) + "', '" + Esc(eventType) + "', '" + Esc(TruncateUtf8(publicDetail, 240)) + "', '" +
            Esc(TruncateUtf8(internalDetail, 450)) + "', UNIX_TIMESTAMP())");
    }

    std::vector<uint32_t> ReadUIntArray(Json const& args, char const* key, size_t maxCount)
    {
        std::vector<uint32_t> out;
        Json const* arr = args.Find(key);
        if (!arr || arr->IsNull())
            return out;
        if (!arr->IsArray())
            throw McpToolError(std::string(key) + " 必须是整数数组");
        for (Json const& v : arr->Items())
        {
            int64_t const n = v.AsInt(0);
            if (n <= 0 || n > 0xFFFFFFFFLL)
                throw McpToolError(std::string(key) + " 中存在非法正整数");
            out.push_back(static_cast<uint32_t>(n));
            if (out.size() >= maxCount)
                break;
        }
        return out;
    }

    std::vector<ExtToolDef> BuildFeedbackTools()
    {
        return
        {
            { "agent_register", "向 worldserver MCP 报到并登记 Agent 心跳与能力信息（返回本 Key 对应的 agentId、生效 scopes 与建议轮询间隔）。",
                ParseToolSchema(R"({"type":"object","properties":{"name":{"type":"string"},"clientInfo":{"type":"string"},"webhookUrl":{"type":"string","description":"可选，仅允许本机回环或内网 http:// 地址"}}})"),
                &ToolAgentRegister },
            { "feedback_poll", "轮询拉取玩家反馈工单（keyset 游标 afterId 分页，不会因并发修改漏单）。传 claim=true 时原子认领返回的单并默认带回完整上下文。",
                ParseToolSchema(R"({"type":"object","properties":{"states":{"type":"array","items":{"type":"string"}},"category":{"type":"string"},"afterId":{"type":"integer","minimum":0},"limit":{"type":"integer","minimum":1,"maximum":100},"claim":{"type":"boolean"},"leaseSeconds":{"type":"integer","minimum":60,"maximum":1800},"includeContext":{"type":"boolean"}}})"),
                &ToolFeedbackPoll },
            { "feedback_claim", "按工单 id 列表原子认领工单（只有成功抢到租约的 Agent 才会拿到 claimed 结果与完整现场上下文 context）。",
                ParseToolSchema(R"({"type":"object","properties":{"ids":{"type":"array","items":{"type":"integer"}},"leaseSeconds":{"type":"integer"}},"required":["ids"]})"),
                &ToolFeedbackClaim },
            { "feedback_get", "读取单张工单完整详情（含解析后的现场快照 context 与最近处理时间线 events）。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"includeEvents":{"type":"boolean"}},"required":["id"]})"),
                &ToolFeedbackGet },
            { "feedback_heartbeat", "为当前 Agent 持有的工单租约续期（仅续 lease_owner 等于当前 Agent 的工单）。",
                ParseToolSchema(R"({"type":"object","properties":{"ids":{"type":"array","items":{"type":"integer"}},"leaseSeconds":{"type":"integer"}},"required":["ids"]})"),
                &ToolFeedbackHeartbeat },
            { "feedback_reply", "给工单反馈玩家发游戏内中文系统消息（自动加 [小助手] 前缀；玩家在线立即发，离线则下次登录自动送达），并写入时间线。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"text":{"type":"string"},"public":{"type":"boolean"}},"required":["id","text"]})"),
                &ToolFeedbackReply },
            { "feedback_transition", "按状态机推进工单状态（不能直接把状态改为 ready_to_fix；进入 waiting_player_logout 时会自动把反馈玩家加入等待名单并给玩家发等待提示）。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"state":{"type":"string"},"fixTiming":{"type":"string"},"waitingPlayerGuids":{"type":"array","items":{"type":"integer"}},"fixSummary":{"type":"string"},"internalNote":{"type":"string"},"canonicalId":{"type":"integer"},"publicDetail":{"type":"string"},"notifyPlayer":{"type":"boolean"}},"required":["id","state"]})"),
                &ToolFeedbackTransition },
            { "feedback_stats", "查看反馈队列各状态计数、最老待处理单等待秒数与近期活跃 Agent 列表。",
                ParseToolSchema(R"({"type":"object","properties":{}})"),
                &ToolFeedbackStats },
            { "agent_key_issue", "管理员签发新 Agent API Key（明文仅此一次返回，数据库只保存 SHA-256 哈希）。",
                ParseToolSchema(R"({"type":"object","properties":{"agentId":{"type":"string"},"scopes":{"type":"string"},"ratePerMin":{"type":"integer"},"label":{"type":"string"}},"required":["agentId"]})"),
                &ToolAgentKeyIssue },
            { "agent_key_revoke", "管理员吊销指定 agentId 的全部 API Key 并立即清缓存。",
                ParseToolSchema(R"({"type":"object","properties":{"agentId":{"type":"string"},"allowBootstrap":{"type":"boolean"}},"required":["agentId"]})"),
                &ToolAgentKeyRevoke },
            { "agent_list", "管理员查看已注册的 Agent 与 scopes、最后活跃时间。",
                ParseToolSchema(R"({"type":"object","properties":{}})"),
                &ToolAgentList },
            { "feedback_reopen", "管理员重新打开已结/误判工单为 pending。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"reason":{"type":"string"}},"required":["id"]})"),
                &ToolFeedbackReopen },
            { "feedback_create_manual", "管理员自检/代录工具：对指定在线角色 charGuid 走与 .小助手 完全相同的现场采集与入库流水线创建反馈单。",
                ParseToolSchema(R"({"type":"object","properties":{"charGuid":{"type":"integer"},"text":{"type":"string"}},"required":["charGuid","text"]})"),
                &ToolFeedbackCreateManual }
        };
    }
}
