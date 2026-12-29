#include "WorldMcpExt.h"
#include "WorldMcpAssistant.h"
#include "WorldMcpContext.h"
#include "WorldMcpRuntime.h"

#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QueryResult.h"
#include "Transaction.h"

#include <algorithm>
#include <chrono>
#include <cstdlib>
#include <memory>
#include <mutex>
#include <set>
#include <shared_mutex>
#include <unordered_map>

//By leewheel 20261226 在线参数化热修与离线许可白名单事务修复实现
//End By leewheel
namespace WorldMcp
{
    namespace
    {
        constexpr char const* LogCat = "module.worldmcp";

        uint64_t ReadU64(Json const& args, char const* key, uint64_t def = 0)
        {
            Json const* v = args.Find(key);
            if (!v || v->IsNull())
                return def;
            int64_t const n = v->AsInt(def);
            return n < 0 ? def : static_cast<uint64_t>(n);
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

        std::string TruncStr(std::string const& s, size_t maxBytes)
        {
            if (s.size() <= maxBytes)
                return s;
            size_t pos = maxBytes;
            while (pos > 0 && (static_cast<unsigned char>(s[pos]) & 0xC0) == 0x80)
                --pos;
            return s.substr(0, pos);
        }

        uint64_t SteadyMsNow()
        {
            return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
                std::chrono::steady_clock::now().time_since_epoch()).count());
        }

        struct PermitRecord
        {
            uint64_t ticketId = 0;
            std::string agentId;
            uint32_t charGuid = 0;
            std::string operation;
            std::string paramsKey;
            std::string actionSummary;
            uint64_t expiresAtMs = 0;
            bool consumed = false;
            bool executing = false;
            std::string resultDump;
        };

        std::mutex g_permitMutex;
        std::unordered_map<std::string, PermitRecord> g_permits;

        void PrunePermitsLocked(uint64_t nowMs)
        {
            for (auto it = g_permits.begin(); it != g_permits.end();)
            {
                if (it->second.expiresAtMs < nowMs || it->second.consumed && (it->second.expiresAtMs + 1800000ULL) < nowMs)
                    it = g_permits.erase(it);
                else
                    ++it;
            }
            // 超过 5000 条兜底清最旧过期项
        }

        std::string ItemCountColumn(uint32_t slot)
        {
            switch (slot)
            {
                case 1: return "itemcount1";
                case 2: return "itemcount2";
                case 3: return "itemcount3";
                case 4: return "itemcount4";
                case 5: return "itemcount5";
                case 6: return "itemcount6";
                default: return "";
            }
        }

        std::string ReqItemColumn(uint32_t slot)
        {
            return "RequiredItemId" + std::to_string(slot);
        }

        std::string ReqCountColumn(uint32_t slot)
        {
            return "RequiredItemCount" + std::to_string(slot);
        }

        // 校验离线修复模板参数（所有数值都检查范围与任务关联），返回规范化参数 key
        std::string ValidateOfflineOperation(TicketInfo const& t, std::string const& operation, Json const& params)
        {
            if (operation == "quest_item_progress_adjust")
            {
                uint32_t const questId = static_cast<uint32_t>(ReadU64(params, "questId", 0));
                uint32_t const slot = static_cast<uint32_t>(ReadU64(params, "slot", 0));
                int64_t const newCount = params.Find("newCount") ? params.Find("newCount")->AsInt(-1) : -1;
                if (!questId || slot < 1 || slot > 6 || newCount < 0)
                    throw McpToolError("quest_item_progress_adjust 参数须为 questId(>0)、slot(1~6)、newCount(>=0)");

                TicketTargets targets = ParseTicketTargets(t.contextJson);
                bool const related = std::find(targets.relatedQuestIds.begin(), targets.relatedQuestIds.end(), questId) != targets.relatedQuestIds.end();
                bool hasRowInStatus = false;
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `status` FROM `character_queststatus` WHERE `guid` = " + std::to_string(t.charGuid) + " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                    hasRowInStatus = true;
                if (!related && !hasRowInStatus)
                    throw McpToolError("指定任务 " + std::to_string(questId) + " 与工单上下文无关且该角色未接取此任务，拒绝修改");

                int64_t reqItemId = 0, reqCount = 0;
                if (QueryResult r = WorldDatabase.Query(
                        "SELECT `" + ReqItemColumn(slot) + "`, `" + ReqCountColumn(slot) + "` FROM `quest_template` WHERE `ID` = " + std::to_string(questId) + " LIMIT 1"))
                {
                    Field* f = r->Fetch();
                    reqItemId = FI64(f[0]);
                    reqCount = FI64(f[1]);
                }
                if (reqItemId <= 0)
                    throw McpToolError("任务 " + std::to_string(questId) + " 的第 " + std::to_string(slot) + " 槽位不是有效任务物品需求槽位，拒绝写入");

                if (newCount > reqCount)
                    throw McpToolError("newCount 超过该任务槽位的需求数量上限（需求上限 " + std::to_string(reqCount) + "），禁止超发任务进度");

                std::string const targetCol = ItemCountColumn(slot);
                if (QueryResult cur = CharacterDatabase.Query(
                        "SELECT `" + targetCol + "` FROM `character_queststatus` WHERE `guid` = " + std::to_string(t.charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                {
                    (void)cur;
                }
                else
                    throw McpToolError("该角色当前没有此任务的 character_queststatus 进度行（若任务状态卡死请用 quest_remove_stuck_progress）");

                return std::to_string(questId) + "|" + std::to_string(slot) + "|" + std::to_string(newCount);
            }

            if (operation == "quest_remove_stuck_progress")
            {
                uint32_t const questId = static_cast<uint32_t>(ReadU64(params, "questId", 0));
                int64_t const expectedStatus = ReadU64(params, "expectedStatus", 0);
                if (!questId || (expectedStatus != 5 && expectedStatus != 3))
                    throw McpToolError("quest_remove_stuck_progress 参数须为 questId(>0)、expectedStatus(3=进行中卡死或 5=失败卡死；绝不允许动已完成/已领奖状态)");

                TicketTargets targets = ParseTicketTargets(t.contextJson);
                bool const related = std::find(targets.relatedQuestIds.begin(), targets.relatedQuestIds.end(), questId) != targets.relatedQuestIds.end();
                if (!related)
                    throw McpToolError("指定任务不在工单关联任务列表中，拒绝删除角色任务进度行");

                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `active` FROM `character_queststatus_rewarded` WHERE `guid` = " + std::to_string(t.charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                    throw McpToolError("该角色在 character_queststatus_rewarded 中已有此任务记录，拒绝删除进度行以防重复领取奖励");

                return std::to_string(questId) + "|" + std::to_string(expectedStatus);
            }

            throw McpToolError("不支持的离线修复模板 operation：" + operation + "（支持 quest_item_progress_adjust / quest_remove_stuck_progress）");
        }

        bool IsCharacterOnlineDb(uint32_t charGuid)
        {
            if (QueryResult r = CharacterDatabase.Query("SELECT `online` FROM `characters` WHERE `guid` = " + std::to_string(charGuid) + " LIMIT 1"))
                return FI64(r->Fetch()[0]) != 0;
            return false;
        }

        struct GrantWorldResult
        {
            bool ok = false;
            std::string reason;
            uint32_t bagBefore = 0;
            uint32_t bagAfter = 0;
            uint32_t grantedCount = 0;
        };

        Json ToolRepairGrantItem(Json const& args, Caller const& caller)
        {
            RequireAssistantWriteAllowed();
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);
            if (t.state != "claimed" && t.state != "investigating" && t.state != "fixing_now")
                throw McpToolError("当前工单状态 " + t.state + " 不允许执行在线物品补发（须为 claimed / investigating / fixing_now）");

            uint32_t const itemId = static_cast<uint32_t>(ReadU64(args, "itemEntry", ReadU64(args, "itemId", 0)));
            uint32_t const wantCount = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(args, "count", 1), 1, 10));
            if (!itemId)
                throw McpToolError("需要提供有效 itemEntry");

            TicketTargets targets = ParseTicketTargets(t.contextJson);
            if (!targets.allowedItems.count(itemId))
                throw McpToolError("物品 " + std::to_string(itemId) + " 不在该工单现场上下文关联物品白名单内（只允许工单提到的物品、需求物品、链接物品或现场掉落预览物品）");
            uint32_t const reqCount = targets.requiredCountByItem.count(itemId) ? targets.requiredCountByItem[itemId] : 0;

            // 若背包为满导致 AddItem 部分失败，核心 Player::AddItem 已处理可放空间并返回 bool
            auto res = std::make_shared<GrantWorldResult>();
            std::string wtError;
            bool const ok = RunOnWorldThread([res, charGuid = t.charGuid, itemId, wantCount, reqCount]()
            {
                Player* foundPlayer = nullptr;
                {
                    std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                    for (auto const& kv : ObjectAccessor::GetPlayers())
                        if (kv.second && !kv.second->IsBot() && kv.second->GetGUID().GetCounter() == charGuid)
                        {
                            foundPlayer = kv.second;
                            break;
                        }
                }
                if (!foundPlayer || !foundPlayer->IsInWorld())
                {
                    res->reason = "玩家当前不在线（或处于跨图加载中），请改用等待下线/下次在线修复流程";
                    return;
                }
                res->bagBefore = foundPlayer->GetItemCount(itemId, true);
                uint32_t maxAllowed = reqCount > 0
                    ? (reqCount > res->bagBefore ? std::min<uint32_t>(wantCount, reqCount - res->bagBefore) : 0U)
                    : (res->bagBefore == 0 ? std::min<uint32_t>(wantCount, 1U) : 0U);
                if (maxAllowed == 0)
                {
                    res->reason = "玩家背包/仓库已有数量满足或超出需求（当前 " + std::to_string(res->bagBefore) +
                        (reqCount ? "，任务需求 " + std::to_string(reqCount) : "") + "），禁止补发掩盖逻辑问题，请检查交付/完成条件";
                    return;
                }
                if (foundPlayer->AddItem(itemId, maxAllowed))
                {
                    res->grantedCount = maxAllowed;
                    res->bagAfter = foundPlayer->GetItemCount(itemId, true);
                    res->ok = true;
                }
                else
                    res->reason = "核心 AddItem 执行返回失败（可能是背包空间不足），未发放";
            }, 8000, wtError);

            if (!ok)
                throw McpToolError("在线补发调用世界线程失败：" + wtError);
            if (!res->ok)
                throw McpToolError(res->reason);

            std::string const publicMsg = "已为你补发关联物品（entry=" + std::to_string(itemId) + "）x" + std::to_string(res->grantedCount) +
                "（补发前持有 " + std::to_string(res->bagBefore) + "，补发后 " + std::to_string(res->bagAfter) + "）。请继续留意根因核查结果。";
            InsertTicketEvent(id, "agent:" + caller.agentId, "repair_grant_item", publicMsg, "item=" + std::to_string(itemId) + ", granted=" + std::to_string(res->grantedCount));
            Assistant::DeliverTextToPlayer(t.charGuid, id, publicMsg);
            LOG_INFO(LogCat, "MCP 在线热修：Agent {} 为工单 #{} 玩家 {} 补发物品 {} x{}", caller.agentId, id, t.playerName, itemId, res->grantedCount);

            Json out = Json::Object();
            out.Set("granted", true);
            out.Set("ticketId", static_cast<int64_t>(id));
            out.Set("itemEntry", static_cast<int64_t>(itemId));
            out.Set("grantedCount", static_cast<int64_t>(res->grantedCount));
            out.Set("bagBefore", static_cast<int64_t>(res->bagBefore));
            out.Set("bagAfter", static_cast<int64_t>(res->bagAfter));
            out.Set("note", "这只是在线个体应急补偿；如根因为掉落/条件 bug，请继续修复根因并闭环工单");
            return out;
        }

        Json ToolOfflineRepairPermit(Json const& args, Caller const& caller)
        {
            RequireAssistantWriteAllowed();
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);
            if (t.state != "ready_to_fix")
                throw McpToolError("离线修复许可只允许在工单状态为 ready_to_fix 时签发（当前 state=" + t.state + "）。请先将状态改为 waiting_player_logout 并等玩家退出游戏");

            std::string const operation = args.GetString("operation", "");
            Json params = Json::Object();
            if (Json const* p = args.Find("params"); p && p->IsObject())
                params = *p;
            std::string const paramsKey = ValidateOfflineOperation(t, operation, params);
            std::string const actionSummary = TruncStr(args.GetString("actionSummary", "按已核实方案执行离线角色数据修复"), 400);

            std::string wtCheckErr;
            if (IsCharacterOnlineDb(t.charGuid) || IsCharOnlineOnWorld(t.charGuid, wtCheckErr))
            {
                throw McpToolError("角色当前仍在线，不能签发离线修复许可");
            }

            std::string const token = "wop_" + RandomHex(24);
            std::string const hash = Sha256Hex(token);
            uint64_t const nowMs = SteadyMsNow();
            {
                std::lock_guard<std::mutex> lock(g_permitMutex);
                if (g_permits.size() > 500)
                    PrunePermitsLocked(nowMs);
                PermitRecord rec;
                rec.ticketId = id;
                rec.agentId = caller.agentId;
                rec.charGuid = t.charGuid;
                rec.operation = operation;
                rec.paramsKey = paramsKey;
                rec.actionSummary = actionSummary;
                rec.expiresAtMs = nowMs + 5ULL * 60ULL * 1000ULL;
                g_permits[hash] = std::move(rec);
            }

            Json out = Json::Object();
            out.Set("permitToken", token);
            out.Set("ticketId", static_cast<int64_t>(id));
            out.Set("operation", operation);
            out.Set("expiresInSeconds", 300);
            out.Set("note", "一次性许可：绑定工单、角色、操作模板与参数哈希；执行前会再次确认玩家未上线，重复提交返回首次结果不会重复执行");
            return out;
        }

        Json ToolOfflineRepairExecute(Json const& args, Caller const& caller)
        {
            RequireAssistantWriteAllowed();
            uint64_t const id = ReadU64(args, "id", 0);
            std::string const permitToken = args.GetString("permitToken", "");
            std::string const operation = args.GetString("operation", "");
            Json params = Json::Object();
            if (Json const* p = args.Find("params"); p && p->IsObject())
                params = *p;
            if (permitToken.empty() || !id)
                throw McpToolError("需要提供 id 和 permitToken");

            std::string const hash = Sha256Hex(permitToken);
            struct BusyGuard
            {
                std::string h;
                bool active = false;
                ~BusyGuard()
                {
                    if (active)
                    {
                        std::lock_guard<std::mutex> l(g_permitMutex);
                        auto it = g_permits.find(h);
                        if (it != g_permits.end())
                            it->second.executing = false;
                    }
                }
            } busyGuard;

            std::string expectedParamsKey;
            {
                std::lock_guard<std::mutex> lock(g_permitMutex);
                auto it = g_permits.find(hash);
                if (it == g_permits.end())
                    throw McpToolError("permit 不存在、无效或已被服务端重启清理，请重新申请 offline_repair_permit");
                PermitRecord& rec = it->second;

                if (rec.consumed)
                {
                    Json cached;
                    std::string err;
                    if (Json::Parse(rec.resultDump, cached, err) && cached.IsObject())
                    {
                        cached.Set("replayedCachedResult", true);
                        return cached;
                    }
                    throw McpToolError("该 permit 已消费且无法解析缓存结果，请用 feedback_get 查看工单最新状态");
                }

                uint64_t const nowMs = SteadyMsNow();
                if (nowMs > rec.expiresAtMs)
                    throw McpToolError("permit 已超过 5 分钟有效期，请重新申请");
                if (rec.executing)
                    throw McpToolError("该 permit 正在被执行中，请稍候并用 feedback_get 查看工单结果");
                if (rec.ticketId != id || (rec.agentId != caller.agentId && !caller.IsAdmin()) || rec.operation != operation)
                    throw McpToolError("permit 绑定的工单/Agent/操作模板与本次请求不匹配");

                expectedParamsKey = rec.paramsKey;
                rec.executing = true;
                busyGuard.h = hash;
                busyGuard.active = true;
            }

            auto markDone = [&hash](bool consumed, std::string const& resultDump)
            {
                std::lock_guard<std::mutex> lock(g_permitMutex);
                auto it = g_permits.find(hash);
                if (it != g_permits.end())
                {
                    it->second.executing = false;
                    if (consumed)
                        it->second.consumed = true;
                    if (!resultDump.empty())
                        it->second.resultDump = resultDump;
                }
            };

            TicketInfo t;
            if (!LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);
            if (t.state != "ready_to_fix")
                throw McpToolError("工单当前不再是 ready_to_fix（state=" + t.state + "），拒绝离线写入");

            std::string const paramsKey = ValidateOfflineOperation(t, operation, params);
            if (paramsKey != expectedParamsKey)
                throw McpToolError("permit 绑定的参数与本次请求参数不一致（permit 参数锁定保护）");

            // 执行前最后双重确认：角色仍然离线（DB online=0 且世界线程无在线 Player）
            std::string wtOnlineErr;
            bool const onlineWorld = IsCharOnlineOnWorld(t.charGuid, wtOnlineErr);
            bool const onlineDb = IsCharacterOnlineDb(t.charGuid);
            if (onlineWorld || onlineDb)
            {
                CharacterDatabase.DirectExecute(
                    "UPDATE `world_mcp_feedback` SET `state` = 'aborted_player_online', `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " +
                    std::to_string(id) + " AND `state` = 'ready_to_fix'");
                InsertTicketEvent(id, "server", "aborted_player_online", "执行离线修复前发现玩家已重新上线，已安全中止且未写入任何数据", "");

                Json aborted = Json::Object();
                aborted.Set("executed", false);
                aborted.Set("abortedPlayerOnline", true);
                aborted.Set("ticketId", static_cast<int64_t>(id));
                aborted.Set("ticketState", "aborted_player_online");
                aborted.Set("reason", "玩家已重新上线，已中止离线操作且未写入数据，工单已转 aborted_player_online");
                markDone(true, aborted.Dump());
                busyGuard.active = false;
                return aborted;
            }

            // 单事务执行 + 回读验证
            uint32_t charGuid = t.charGuid;
            Json result = Json::Object();
            bool committed = false;
            std::string beforeInfo, afterInfo;
            bool verified = false;

            if (operation == "quest_item_progress_adjust")
            {
                uint32_t const questId = static_cast<uint32_t>(std::strtoul(paramsKey.c_str(), nullptr, 10));
                size_t const sep1 = paramsKey.find('|');
                uint32_t const slot = static_cast<uint32_t>(std::strtoul(paramsKey.c_str() + sep1 + 1, nullptr, 10));
                int64_t const newCount = std::strtoll(paramsKey.c_str() + paramsKey.find('|', sep1 + 1) + 1, nullptr, 10);
                std::string const col = ItemCountColumn(slot);

                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `status`, `" + col + "` FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                {
                    Field* f = r->Fetch();
                    int64_t const st = FI64(f[0]);
                    int64_t const before = FI64(f[1]);
                    if (st != 1 && st != 3)
                        throw McpToolError("执行前复核任务 status=" + std::to_string(st) + " 非进行中/可交状态，已取消");
                    beforeInfo = "item" + std::to_string(slot) + "=" + std::to_string(before);

                    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
                    trans->Append("UPDATE `character_queststatus` SET `" + col + "` = " + std::to_string(newCount) +
                        " WHERE `guid` = " + std::to_string(charGuid) + " AND `quest` = " + std::to_string(questId) + " AND `status` IN (1, 3)");
                    //By leewheel 20261226 必须同步提交事务：CommitTransaction 为异步入队，紧接着回读校验会读到旧值
                    CharacterDatabase.DirectCommitTransaction(trans);
                    committed = true;

                    if (QueryResult rb = CharacterDatabase.Query(
                            "SELECT `" + col + "` FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) +
                            " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                    {
                        int64_t const after = FI64(rb->Fetch()[0]);
                        afterInfo = "item" + std::to_string(slot) + "=" + std::to_string(after);
                        verified = (after == newCount);
                    }
                }
            }
            else if (operation == "quest_remove_stuck_progress")
            {
                uint32_t const questId = static_cast<uint32_t>(std::strtoul(paramsKey.c_str(), nullptr, 10));
                int64_t const expectedStatus = std::strtoll(paramsKey.c_str() + paramsKey.find('|') + 1, nullptr, 10);
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `status` FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                {
                    int64_t const curStatus = FI64(r->Fetch()[0]);
                    if (curStatus != expectedStatus)
                        throw McpToolError("执行前复核任务 status=" + std::to_string(curStatus) + " 与预期 " + std::to_string(expectedStatus) + " 不一致，已取消");
                    beforeInfo = "row_exists(status=" + std::to_string(curStatus) + ")";

                    CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
                    trans->Append("DELETE FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " AND `status` = " + std::to_string(expectedStatus));
                    //By leewheel 20261226 必须同步提交事务：CommitTransaction 为异步入队，紧接着回读校验会读到旧值
                    CharacterDatabase.DirectCommitTransaction(trans);
                    committed = true;

                    if (QueryResult rb = CharacterDatabase.Query(
                            "SELECT COUNT(*) FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) +
                            " AND `quest` = " + std::to_string(questId)))
                    {
                        int64_t const left = FI64(rb->Fetch()[0]);
                        afterInfo = "rowCount=" + std::to_string(left);
                        verified = (left == 0);
                    }
                }
            }

            result.Set("executed", committed);
            result.Set("verified", verified);
            result.Set("ticketId", static_cast<int64_t>(id));
            result.Set("operation", operation);
            result.Set("charGuid", static_cast<int64_t>(charGuid));
            result.Set("before", beforeInfo);
            result.Set("after", afterInfo);

            if (!committed || !verified)
            {
                result.Set("ticketState", "needs_human");
                markDone(true, result.Dump());
                busyGuard.active = false;
                InsertTicketEvent(id, "agent:" + caller.agentId, "offline_repair_failed", "离线修复执行后回读校验未通过，需人工核查", beforeInfo + " -> " + afterInfo);
                CharacterDatabase.DirectExecute(
                    "UPDATE `world_mcp_feedback` SET `state` = 'needs_human', `verify_json` = '" + Assistant::EscapeSql(result.Dump()) +
                    "', `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " + std::to_string(id));
                return result;
            }

            // 把 actionSummary 从 permit 重新取一次（不跨锁持有引用）
            std::string actionSummary;
            {
                std::lock_guard<std::mutex> lock(g_permitMutex);
                auto it = g_permits.find(hash);
                if (it != g_permits.end())
                    actionSummary = it->second.actionSummary;
            }
            std::string const summary = actionSummary + "（执行并回读验证一致：" + afterInfo + "）";
            result.Set("ticketState", "resolved");
            result.Set("summary", summary);
            markDone(true, result.Dump());
            busyGuard.active = false;

            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `state` = 'resolved', `fix_summary` = '" + Assistant::EscapeSql(TruncStr(summary, 450)) +
                "', `verify_json` = '" + Assistant::EscapeSql(result.Dump()) + "', `resolved_at` = UNIX_TIMESTAMP(), "
                "`lease_owner` = '', `lease_expires_at` = 0, `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " + std::to_string(id));
            InsertTicketEvent(id, "agent:" + caller.agentId, "offline_repair_done", "离线安全修复已完成并验证通过", beforeInfo + " -> " + afterInfo);
            Assistant::DeliverTextToPlayer(t.charGuid, id,
                "你反馈的 #" + std::to_string(id) + " 已在离线安全修复中处理完成：" + actionSummary + "。感谢你的耐心与反馈！");

            LOG_INFO(LogCat, "MCP 离线热修完成：Agent {} 修复工单 #{}（角色 guid={}，{}）", caller.agentId, id, charGuid, operation);
            (void)actionSummary;
            return result;
        }

        std::string ValidateRelativePathsField(Json const& args, char const* key)
        {
            Json paths = Json::Array();
            Json const* arr = args.Find(key);
            if (arr && !arr->IsNull())
            {
                if (!arr->IsArray())
                    throw McpToolError(std::string(key) + " 必须是相对路径字符串数组");
                for (Json const& v : arr->Items())
                {
                    std::string const p = v.AsString();
                    if (p.empty())
                        continue;
                    if (p.find("..") != std::string::npos || p.find(':') != std::string::npos || p.front() == '/' || p.front() == '\\')
                        throw McpToolError(std::string(key) + " 只允许项目内相对路径，禁止盘符/绝对路径/上级目录（非法值：" + p + "）");
                    if (p.size() > 200)
                        throw McpToolError(std::string(key) + " 中单路径过长");
                    paths.Push(p);
                }
            }
            return paths.Dump();
        }

        Json ToolRepairSubmitArtifact(Json const& args, Caller const& caller)
        {
            auto ids = ReadUIntArray(args, "ids", 50);
            if (ids.empty())
                throw McpToolError("ids 不能为空（支持一次关联多张同类工单）");
            std::string const summary = TruncStr(args.GetString("summary", ""), 450);
            if (summary.empty())
                throw McpToolError("summary（中文根因与修复摘要）不能为空");
            std::string const readyState = args.GetString("readyState", "awaiting_maintenance");
            if (readyState != "awaiting_maintenance" && readyState != "awaiting_deploy")
                throw McpToolError("readyState 只支持 awaiting_maintenance 或 awaiting_deploy");

            std::string const filesJson = ValidateRelativePathsField(args, "files");
            std::string const sqlFilesJson = ValidateRelativePathsField(args, "sqlFiles");
            std::string const rollbackNote = TruncStr(args.GetString("rollbackNote", ""), 300);

            Json artifact = Json::Object();
            artifact.Set("summary", summary);
            Json filesArr;
            std::string e1;
            Json::Parse(filesJson, filesArr, e1);
            artifact.Set("files", filesArr);
            Json sqlArr;
            Json::Parse(sqlFilesJson, sqlArr, e1);
            artifact.Set("sqlFiles", sqlArr);
            artifact.Set("rollbackNote", rollbackNote);
            artifact.Set("submittedBy", caller.agentId);
            artifact.Set("submittedAt", static_cast<int64_t>(NowUnixSec()));
            std::string const artifactDump = artifact.Dump();

            Json updated = Json::Array();
            Json skipped = Json::Array();
            for (uint32_t rawId : ids)
            {
                uint64_t const id = rawId;
                TicketInfo t;
                if (!LoadTicketInfo(id, t))
                {
                    Json sk = Json::Object();
                    sk.Set("id", static_cast<int64_t>(id));
                    sk.Set("reason", "工单不存在");
                    skipped.Push(std::move(sk));
                    continue;
                }
                try
                {
                    RequireLeaseOwner(t, caller);
                }
                catch (std::exception const& e)
                {
                    Json sk = Json::Object();
                    sk.Set("id", static_cast<int64_t>(id));
                    sk.Set("reason", e.what());
                    skipped.Push(std::move(sk));
                    continue;
                }

                static std::set<std::string> const allowedSrc = {
                    "claimed", "investigating", "ready_to_fix", "fixing_now", "fixing_offline",
                    "awaiting_maintenance", "awaiting_deploy", "waiting_player_logout"
                };
                if (!allowedSrc.count(t.state))
                {
                    Json sk = Json::Object();
                    sk.Set("id", static_cast<int64_t>(id));
                    sk.Set("reason", "当前状态 " + t.state + " 不可直接提交维护窗口产物");
                    skipped.Push(std::move(sk));
                    continue;
                }

                CharacterDatabase.DirectExecute(
                    "UPDATE `world_mcp_feedback` SET `state` = '" + readyState + "', `fix_timing` = 'maintenance_window', "
                    "`fix_summary` = '" + Assistant::EscapeSql(summary) + "', `artifact_json` = '" + Assistant::EscapeSql(artifactDump) +
                    "', `lease_expires_at` = UNIX_TIMESTAMP() + " + std::to_string(GetSettings().claimLeaseSeconds) +
                    ", `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " + std::to_string(id));
                InsertTicketEvent(id, "agent:" + caller.agentId, "artifact_submitted",
                    readyState == "awaiting_deploy" ? "修复产物已完成，等待版本上线生效" : "已备好根因修复方案与变更清单，等待停服更新生效",
                    summary);
                updated.Push(static_cast<int64_t>(id));
            }

            Json out = Json::Object();
            out.Set("updatedIds", std::move(updated));
            out.Set("skipped", std::move(skipped));
            out.Set("note", "仅登记产物与变更清单，不会触发编译、重启或向非本进程连接库写数据");
            return out;
        }

        Json ToolRepairComplete(Json const& args, Caller const& caller)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);

            std::string const summary = TruncStr(args.GetString("summary", ""), 450);
            if (summary.empty())
                throw McpToolError("summary（中文处理结论）不能为空");
            Json const* verify = args.Find("verifyJson");
            if (!verify || !verify->IsObject() || verify->Size() == 0)
                throw McpToolError("verifyJson 必填且为非空对象（请附修复前后对比、回读验证或回归验证证据，不能只口头声明修好）");

            bool const closeRelated = args.GetBool("closeRelated", false);
            bool const notifyPlayer = args.GetBool("notifyPlayer", true);

            CharacterDatabase.DirectExecute(
                "UPDATE `world_mcp_feedback` SET `state` = 'resolved', `fix_summary` = '" + Assistant::EscapeSql(summary) +
                "', `verify_json` = '" + Assistant::EscapeSql(verify->Dump()) + "', `resolved_at` = UNIX_TIMESTAMP(), "
                "`lease_owner` = '', `lease_expires_at` = 0, `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " + std::to_string(id));
            InsertTicketEvent(id, "agent:" + caller.agentId, "resolved", summary, verify->Dump());

            if (notifyPlayer)
                Assistant::DeliverTextToPlayer(t.charGuid, id, "你反馈的 #" + std::to_string(id) + " 已有处理结果：" + summary + "。感谢你的反馈！");

            uint32_t relatedClosed = 0;
            if (closeRelated)
            {
                std::vector<uint32_t> toClose;
                std::unordered_map<uint32_t, uint32_t> guidById;
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `id`, `char_guid` FROM `world_mcp_feedback` WHERE `canonical_id` = " + std::to_string(id) +
                        " AND `id` <> " + std::to_string(id) + " AND `state` NOT IN ('resolved','recorded','rejected','duplicate')"))
                    do
                    {
                        Field* f = r->Fetch();
                        uint32_t const cid = static_cast<uint32_t>(FI64(f[0]));
                        toClose.push_back(cid);
                        guidById[cid] = static_cast<uint32_t>(FI64(f[1]));
                    } while (r->NextRow());

                for (uint32_t cid : toClose)
                {
                    CharacterDatabase.DirectExecute(
                        "UPDATE `world_mcp_feedback` SET `state` = 'duplicate', `fix_summary` = '与主工单 #" + std::to_string(id) +
                        " 同源，已随主工单修复一并关闭', `resolved_at` = UNIX_TIMESTAMP(), `updated_at` = UNIX_TIMESTAMP() WHERE `id` = " +
                        std::to_string(cid));
                    InsertTicketEvent(cid, "agent:" + caller.agentId, "linked_closed", "已随主工单 #" + std::to_string(id) + " 一并解决关闭", "");
                    Assistant::DeliverTextToPlayer(guidById[cid], cid, "你反馈的 #" + std::to_string(cid) + "（与 #" + std::to_string(id) + " 同源）已随主工单修复解决，感谢你的反馈！");
                    ++relatedClosed;
                }
            }

            Json out = Json::Object();
            out.Set("id", static_cast<int64_t>(id));
            out.Set("resolved", true);
            out.Set("relatedClosedCount", static_cast<int64_t>(relatedClosed));
            return out;
        }
    }

    std::vector<ExtToolDef> BuildRepairExecTools()
    {
        return
        {
            { "repair_grant_item", "在线参数化安全补发：只允许发给工单反馈玩家本人、且仅限工单现场上下文关联的物品，带任务需求数量与背包/仓库持有防超发护栏；走世界线程核心 API 并回读验证。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"itemEntry":{"type":"integer"},"count":{"type":"integer","minimum":1,"maximum":10}},"required":["id","itemEntry"]})"),
                &ToolRepairGrantItem },
            { "offline_repair_permit", "为处于 ready_to_fix（已确认相关玩家离线）的工单签发一次性离线修复许可（5 分钟有效，绑定操作模板与参数）。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"operation":{"type":"string"},"params":{"type":"object"},"actionSummary":{"type":"string"}},"required":["id","operation","params"]})"),
                &ToolOfflineRepairPermit },
            { "offline_repair_execute", "凭一次性 permit 执行白名单离线修复（内部单事务 + 参数绑定整数操作 + 执行前双重复核玩家未上线 + 回读验证 + 重复提交幂等返回首次结果）。成功后将工单置 resolved 并安排玩家通知。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"permitToken":{"type":"string"},"operation":{"type":"string"},"params":{"type":"object"}},"required":["id","permitToken","operation","params"]})"),
                &ToolOfflineRepairExecute },
            { "repair_submit_artifact", "登记根因修复产物（中文摘要、相对路径源码/SQL 文件清单、回滚说明），把工单推进到 awaiting_maintenance 或 awaiting_deploy。只登记，不触发编译或重启。",
                ParseToolSchema(R"({"type":"object","properties":{"ids":{"type":"array","items":{"type":"integer"}},"summary":{"type":"string"},"files":{"type":"array","items":{"type":"string"}},"sqlFiles":{"type":"array","items":{"type":"string"}},"rollbackNote":{"type":"string"},"readyState":{"type":"string","enum":["awaiting_maintenance","awaiting_deploy"]}},"required":["ids","summary"]})"),
                &ToolRepairSubmitArtifact },
            { "repair_complete", "登记修复完成并强制要求非空 verifyJson 验证证据，将工单置 resolved，触发玩家在线/下次上线通知；可选批量关闭显式聚合到本单的子工单。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"summary":{"type":"string"},"verifyJson":{"type":"object"},"closeRelated":{"type":"boolean"},"notifyPlayer":{"type":"boolean"}},"required":["id","summary","verifyJson"]})"),
                &ToolRepairComplete }
        };
    }

    std::vector<ExtToolDef> BuildRepairTools()
    {
        auto a = BuildDiagnoseTools();
        auto b = BuildRepairExecTools();
        a.insert(a.end(), b.begin(), b.end());
        return a;
    }

    std::vector<ExtToolDef> BuildExtTools()
    {
        static std::vector<ExtToolDef> const all = []()
        {
            std::vector<ExtToolDef> v = BuildFeedbackTools();
            auto r = BuildRepairTools();
            v.insert(v.end(), r.begin(), r.end());
            return v;
        }();
        return all;
    }
}
