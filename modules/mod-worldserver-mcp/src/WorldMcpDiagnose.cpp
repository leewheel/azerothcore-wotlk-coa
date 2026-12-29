#include "WorldMcpExt.h"
#include "WorldMcpAssistant.h"
#include "WorldMcpContext.h"
#include "WorldMcpRuntime.h"

#include "DatabaseEnv.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QueryResult.h"

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <memory>
#include <shared_mutex>
#include <unordered_set>

//By leewheel 20261226 MCP 专项诊断工具（placement_check / quest_diagnose / repair_preflight）与共享预检辅助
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

        double ReadDouble(Json const& args, char const* key, double def = 0.0)
        {
            Json const* v = args.Find(key);
            return (v && v->IsNumber()) ? v->AsDouble() : def;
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

        struct PlaceThreadResult
        {
            Json data;
            bool mapLoaded = false;
            bool targetFound = false;
        };

        Json ToolPlacementCheck(Json const& args, Caller const& /*caller*/)
        {
            uint64_t const spawnGuid = ReadU64(args, "spawnGuid", 0);
            uint32_t const mapId = static_cast<uint32_t>(ReadU64(args, "mapId", 0));
            uint32_t const instanceId = static_cast<uint32_t>(ReadU64(args, "instanceId", 0));
            bool const hasCoords = args.Find("x") && args.Find("y") && args.Find("z");
            //By leewheel 20261226 mapId=0 是东部王国合法地图 ID，必须按参数是否存在判断，不能按非零真值判断
            if (!spawnGuid && !(args.Find("mapId") && hasCoords))
                throw McpToolError("placement_check 需要提供 spawnGuid，或同时提供 mapId 与 x/y/z 坐标");
            //End By leewheel

            float const x = static_cast<float>(ReadDouble(args, "x", 0));
            float const y = static_cast<float>(ReadDouble(args, "y", 0));
            float const z = static_cast<float>(ReadDouble(args, "z", 0));
            float const radius = std::clamp(static_cast<float>(ReadDouble(args, "radius", 30.0)), 1.0f, 100.0f);

            auto res = std::make_shared<PlaceThreadResult>();
            std::string error;
            bool const ok = RunOnWorldThread([res, mapId, instanceId, x, y, z, radius, spawnGuid]()
            {
                res->data = Context::BuildPlacementAtOnWorldThread(mapId, instanceId, x, y, z, radius, spawnGuid, res->mapLoaded, res->targetFound);
            }, 8000, error);
            if (!ok)
                throw McpToolError("位置高度复核失败（世界线程）：" + error);

            Json out = std::move(res->data);
            out.Set("spawnGuid", static_cast<int64_t>(spawnGuid));

            // 世界线程结果出来后，在 HTTP 线程补中文名与数据库行坐标对比（含地图未加载时的纯库数据兜底）
            std::vector<uint32_t> entries, spawnIds;
            if (Json const* arr = out.Find("nearbyGameObjects"))
            {
                for (Json const& g : arr->Items())
                {
                    entries.push_back(static_cast<uint32_t>(g.GetInt("entry", 0)));
                    uint32_t const sg = static_cast<uint32_t>(g.GetInt("spawnGuid", 0));
                    if (sg)
                        spawnIds.push_back(sg);
                }
            }
            if (spawnGuid)
                spawnIds.push_back(static_cast<uint32_t>(spawnGuid));

            auto names = Context::LoadZhNames(2, entries);
            if (Json const* arr = out.Find("nearbyGameObjects"))
            {
                Json rebuilt = Json::Array();
                for (Json const& g : arr->Items())
                {
                    Json copy = g;
                    uint32_t const e = static_cast<uint32_t>(g.GetInt("entry", 0));
                    copy.Set("nameZh", names.count(e) ? names[e] : g.GetString("nameEn", ""));
                    rebuilt.Push(std::move(copy));
                }
                out.Set("nearbyGameObjects", std::move(rebuilt));
            }

            std::string inIds;
            for (size_t i = 0; i < spawnIds.size(); ++i)
                inIds += (i ? "," : "") + std::to_string(spawnIds[i]);

            std::unordered_map<uint32_t, Json> dbMap;
            if (!spawnIds.empty())
            {
                if (QueryResult r = WorldDatabase.Query(
                        "SELECT `guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`, `Comment` FROM `gameobject` WHERE `guid` IN (" + inIds + ")"))
                    do
                    {
                        Field* f = r->Fetch();
                        uint32_t const guid = static_cast<uint32_t>(FI64(f[0]));
                        Json db = Json::Object();
                        db.Set("spawnGuid", static_cast<int64_t>(guid));
                        db.Set("entry", FI64(f[1]));
                        db.Set("mapId", FI64(f[2]));
                        double const dx = std::strtod(FStr(f[3]).c_str(), nullptr);
                        double const dy = std::strtod(FStr(f[4]).c_str(), nullptr);
                        double const dz = std::strtod(FStr(f[5]).c_str(), nullptr);
                        db.Set("x", std::round(dx * 100.0) / 100.0);
                        db.Set("y", std::round(dy * 100.0) / 100.0);
                        db.Set("z", std::round(dz * 100.0) / 100.0);
                        db.Set("o", std::strtod(FStr(f[6]).c_str(), nullptr));
                        db.Set("comment", FStr(f[7]));
                        dbMap[guid] = std::move(db);
                    } while (r->NextRow());
            }

            if (spawnGuid && dbMap.count(static_cast<uint32_t>(spawnGuid)))
                out.Set("dbSpawn", dbMap[static_cast<uint32_t>(spawnGuid)]);
            if (spawnGuid && !res->targetFound && dbMap.count(static_cast<uint32_t>(spawnGuid)))
            {
                Json const& db = dbMap[static_cast<uint32_t>(spawnGuid)];
                out.Set("staticPlacementHintNote", std::string("该 spawnGuid 的地图/刷新点当前未在内存中激活（未加载或暂时消失），已返回数据库刷新行坐标；可参考坐标做离线分析"));
                out.Set("staticZ", db.GetDouble("z", 0));
            }
            return out;
        }

        Json ToolQuestDiagnose(Json const& args, Caller const& /*caller*/)
        {
            uint32_t const questId = static_cast<uint32_t>(ReadU64(args, "questId", 0));
            if (!questId)
                throw McpToolError("需要提供非零 questId");
            uint32_t const charGuid = static_cast<uint32_t>(ReadU64(args, "charGuid", 0));

            uint32_t mapId = static_cast<uint32_t>(ReadU64(args, "mapId", 0));
            float px = 0, py = 0, pz = 0;
            bool onlineDb = false;
            if (charGuid)
            {
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `map`, `position_x`, `position_y`, `position_z`, `online` FROM `characters` WHERE `guid` = " + std::to_string(charGuid) + " LIMIT 1"))
                {
                    Field* f = r->Fetch();
                    if (!mapId)
                        mapId = static_cast<uint32_t>(FI64(f[0]));
                    px = static_cast<float>(std::strtod(FStr(f[1]).c_str(), nullptr));
                    py = static_cast<float>(std::strtod(FStr(f[2]).c_str(), nullptr));
                    pz = static_cast<float>(std::strtod(FStr(f[3]).c_str(), nullptr));
                    onlineDb = (FI64(f[4]) != 0);
                }
            }
            Json out = Context::BuildQuestDiagnose(questId, charGuid, mapId, px, py, pz);
            if (charGuid)
                out.Set("characterOnlineInDb", onlineDb);
            out.Set("note", "掉落来源已展开 reference_loot_template 多层引用；数值与分布为客观证据，结论请结合目标条件与相位判断");
            return out;
        }

        struct GrantPreview
        {
            bool online = false;
            uint32_t bagCount = 0;
            bool ranOk = false;
        };

        Json ToolRepairPreflight(Json const& args, Caller const& caller)
        {
            uint64_t const id = ReadU64(args, "id", 0);
            TicketInfo t;
            if (!id || !LoadTicketInfo(id, t))
                throw McpToolError("工单不存在");
            RequireLeaseOwner(t, caller);

            std::string const action = args.GetString("plannedAction", "");
            Json params = Json::Object();
            if (Json const* p = args.Find("params"); p && p->IsObject())
                params = *p;

            Json blockers = Json::Array();
            Json facts = Json::Object();
            facts.Set("ticketState", t.state);
            facts.Set("ticketCharGuid", static_cast<int64_t>(t.charGuid));
            facts.Set("leaseOwner", t.leaseOwner);

            if (!GetSettings().allowWrite)
                blockers.Push("全局配置 WorldMcp.AllowWrite = 0（修复类写工具未开启）");
            if (IsRepairWriteBlocked())
                blockers.Push("当前 Characters 端口命中了配置的保护端口 ProtectedDbPort，写操作被保护拦截");

            std::string wtErr;
            bool const onlineWorld = IsCharOnlineOnWorld(t.charGuid, wtErr, 4000);
            bool onlineDb = false;
            if (QueryResult r = CharacterDatabase.Query("SELECT `online` FROM `characters` WHERE `guid` = " + std::to_string(t.charGuid) + " LIMIT 1"))
                onlineDb = (FI64(r->Fetch()[0]) != 0);
            facts.Set("playerOnlineWorld", onlineWorld);
            facts.Set("playerOnlineDb", onlineDb);

            std::string recommendedTiming = onlineWorld ? "live_safe" : "after_player_logout";

            if (action == "grant_item")
            {
                uint32_t const itemId = static_cast<uint32_t>(ReadU64(params, "itemEntry", ReadU64(params, "itemId", 0)));
                uint32_t const wantCount = static_cast<uint32_t>(std::clamp<uint64_t>(ReadU64(params, "count", 1), 1, 10));
                TicketTargets targets = ParseTicketTargets(t.contextJson);
                facts.Set("itemInContextWhitelist", targets.allowedItems.count(itemId) > 0);
                if (!itemId || !targets.allowedItems.count(itemId))
                    blockers.Push("物品不在本工单现场上下文关联物品白名单内（需求物品/链接物品/世界铸造掉落预览物品）");

                uint32_t const reqCount = targets.requiredCountByItem.count(itemId) ? targets.requiredCountByItem[itemId] : 0;
                facts.Set("questRequiredCount", static_cast<int64_t>(reqCount));

                auto bagInfo = std::make_shared<GrantPreview>();
                if (onlineWorld)
                    RunOnWorldThread([bagInfo, tChar = t.charGuid, itemId]()
                    {
                        std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                        for (auto const& kv : ObjectAccessor::GetPlayers())
                            if (kv.second && !kv.second->IsBot() && kv.second->GetGUID().GetCounter() == tChar)
                            {
                                bagInfo->online = true;
                                bagInfo->bagCount = kv.second->GetItemCount(itemId, true);
                                bagInfo->ranOk = true;
                                break;
                            }
                    }, 4000, wtErr);
                else if (QueryResult r = CharacterDatabase.Query(
                        "SELECT COALESCE(SUM(`count`), 0) FROM `item_instance` WHERE `owner_guid` = " + std::to_string(t.charGuid) +
                        " AND `itemEntry` = " + std::to_string(itemId)))
                {
                    bagInfo->bagCount = static_cast<uint32_t>(FI64(r->Fetch()[0]));
                    bagInfo->ranOk = true;
                }
                facts.Set("currentBagAndBankCount", static_cast<int64_t>(bagInfo->bagCount));

                uint32_t const maxAllowed = reqCount > 0
                    ? (reqCount > bagInfo->bagCount ? std::min<uint32_t>(wantCount, reqCount - bagInfo->bagCount) : 0U)
                    : (bagInfo->bagCount == 0 ? std::min<uint32_t>(wantCount, 1U) : 0U);
                facts.Set("maxAllowedGrantCount", static_cast<int64_t>(maxAllowed));
                if (maxAllowed == 0)
                    blockers.Push("玩家当前持有数量已满足或超出任务需求数量，禁止通过补发物品掩盖掉落/条件逻辑问题");
            }
            else if (action == "offline_quest_progress" || action == "offline_quest_remove")
            {
                recommendedTiming = "after_player_logout";
                if (onlineWorld || onlineDb)
                    blockers.Push("目标角色当前仍处于在线状态，必须等其退出游戏后再执行离线修复");
                if (t.state != "ready_to_fix")
                    blockers.Push("工单尚未处于 ready_to_fix 状态（当前为 " + t.state + "，服务端确认相关玩家离线后会自动推进）");
            }
            else if (action == "maintenance_only")
            {
                recommendedTiming = "maintenance_window";
            }
            else
                throw McpToolError("plannedAction 不支持：" + action + "（可选 grant_item / offline_quest_progress / offline_quest_remove / maintenance_only）");

            Json out = Json::Object();
            out.Set("ticketId", static_cast<int64_t>(id));
            out.Set("plannedAction", action);
            out.Set("allowed", blockers.Items().empty());
            out.Set("blockers", std::move(blockers));
            out.Set("freshFacts", std::move(facts));
            out.Set("recommendedFixTiming", recommendedTiming);
            return out;
        }
    }

    bool IsCharOnlineOnWorld(uint32_t charGuid, std::string& error, uint32_t timeoutMs)
    {
        if (!charGuid)
            return false;
        auto online = std::make_shared<bool>(false);
        bool const ok = RunOnWorldThread([online, charGuid]()
        {
            std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
            for (auto const& kv : ObjectAccessor::GetPlayers())
                if (kv.second && !kv.second->IsBot() && kv.second->IsInWorld() && kv.second->GetGUID().GetCounter() == charGuid)
                {
                    *online = true;
                    break;
                }
        }, timeoutMs, error);
        if (!ok)
            return true; // 查不到世界线程结果时保守按在线处理，绝不冒险做离线写入
        return *online;
    }

    TicketTargets ParseTicketTargets(std::string const& contextJson)
    {
        TicketTargets t;
        Json ctx;
        std::string err;
        if (contextJson.empty() || !Json::Parse(contextJson, ctx, err) || !ctx.IsObject())
            return t;

        auto collectIds = [&](char const* parentKey, char const* itemKey)
        {
            Json const* parent = ctx.Find(parentKey);
            if (!parent || !parent->IsObject())
                return;
            Json const* arr = parent->Find(itemKey);
            if (!arr || !arr->IsArray())
                return;
            for (Json const& v : arr->Items())
            {
                uint32_t const id = static_cast<uint32_t>(v.GetInt("id", static_cast<uint32_t>(v.AsInt(0))));
                if (id && std::find(t.relatedQuestIds.begin(), t.relatedQuestIds.end(), id) == t.relatedQuestIds.end())
                    t.relatedQuestIds.push_back(id);
            }
        };
        collectIds("mentioned", "questIdsByLink");
        collectIds("mentioned", "questCandidates");

        if (Json const* m = ctx.Find("mentioned"))
        {
            if (Json const* arr = m->Find("itemIdsByLink"); arr && arr->IsArray())
                for (Json const& v : arr->Items())
                {
                    uint32_t const id = static_cast<uint32_t>(v.AsInt(0));
                    if (id)
                        t.allowedItems.insert(id);
                }
            if (Json const* arr = m->Find("itemCandidates"); arr && arr->IsArray())
                for (Json const& v : arr->Items())
                {
                    uint32_t const id = static_cast<uint32_t>(v.GetInt("id", 0));
                    if (id)
                        t.allowedItems.insert(id);
                }
        }

        if (Json const* diags = ctx.Find("questDiagnostics"); diags && diags->IsArray())
        {
            for (Json const& q : diags->Items())
            {
                uint32_t const qid = static_cast<uint32_t>(q.GetInt("questId", 0));
                if (qid && std::find(t.relatedQuestIds.begin(), t.relatedQuestIds.end(), qid) == t.relatedQuestIds.end())
                    t.relatedQuestIds.push_back(qid);
                if (Json const* ri = q.Find("requiredItems"); ri && ri->IsArray())
                    for (Json const& it : ri->Items())
                    {
                        uint32_t const item = static_cast<uint32_t>(it.GetInt("item", 0));
                        uint32_t const req = static_cast<uint32_t>(it.GetInt("requiredCount", 0));
                        if (item)
                        {
                            t.allowedItems.insert(item);
                            if (req > t.requiredCountByItem[item])
                                t.requiredCountByItem[item] = req;
                        }
                    }
            }
        }

        if (Json const* gos = ctx.Find("nearbyGameObjects"); gos && gos->IsArray())
            for (Json const& g : gos->Items())
                if (Json const* lp = g.Find("lootPreview"); lp && lp->IsArray())
                    for (Json const& it : lp->Items())
                    {
                        uint32_t const item = static_cast<uint32_t>(it.GetInt("item", 0));
                        if (item)
                            t.allowedItems.insert(item);
                    }
        return t;
    }

    std::vector<ExtToolDef> BuildDiagnoseTools()
    {
        return
        {
            { "placement_check", "在实时世界里复核指定刷新点 spawnGuid（或 mapId+x/y/z）的位置、地形高度 GetGridHeight、VMap/碰撞地板高度、高度差、室内 WMO 标志、周围物件高度分布，并附数据库刷新行坐标对比。只读。",
                ParseToolSchema(R"({"type":"object","properties":{"spawnGuid":{"type":"integer","description":"gameobject.guid（数据库刷新点 guid）"},"mapId":{"type":"integer"},"instanceId":{"type":"integer"},"x":{"type":"number"},"y":{"type":"number"},"z":{"type":"number"},"radius":{"type":"number","minimum":1,"maximum":100}}})"),
                &ToolPlacementCheck },
            { "quest_diagnose", "任务断点诊断：中英文标题、目标说明、4 个生物/物件目标与 6 个需求物品的完整掉落来源（含 reference_loot_template 多层递归展开、爆率、组、QuestRequired、当前地图刷新数与最近距离）以及在线/离线任务进度与物品持有量。",
                ParseToolSchema(R"({"type":"object","properties":{"questId":{"type":"integer"},"charGuid":{"type":"integer"},"mapId":{"type":"integer"}},"required":["questId"]})"),
                &ToolQuestDiagnose },
            { "repair_preflight", "修复前干跑预检：核对工单租约、玩家最新在线状态（世界线程+库）、背包持有与任务需求数量，给出 allowed、blockers、最新事实与建议的 fixTiming。",
                ParseToolSchema(R"({"type":"object","properties":{"id":{"type":"integer"},"plannedAction":{"type":"string","enum":["grant_item","offline_quest_progress","offline_quest_remove","maintenance_only"]},"params":{"type":"object"}},"required":["id","plannedAction"]})"),
                &ToolRepairPreflight }
        };
    }
}
