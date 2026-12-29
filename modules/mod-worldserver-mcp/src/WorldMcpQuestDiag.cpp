#include "WorldMcpContext.h"
#include "DatabaseEnv.h"
#include "GameObject.h"
#include "ObjectMgr.h"
#include "QueryResult.h"

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdlib>
#include <mutex>
#include <set>
#include <tuple>
#include <unordered_map>
#include <unordered_set>

//By leewheel 20261226 掉落来源反查（含 reference_loot_template 多层递归）与任务掉落诊断实现（非世界线程调用）
//End By leewheel
namespace WorldMcp
{
    namespace Context
    {
        namespace
        {
            std::string FieldStr(Field const& f)
            {
                return f.IsNull() ? std::string() : f.Get<std::string>();
            }

            int64_t FieldI64(Field const& f)
            {
                if (f.IsNull())
                    return 0;
                std::string const s = f.Get<std::string>();
                return s.empty() ? 0 : std::strtoll(s.c_str(), nullptr, 10);
            }

            std::string JoinUInts(std::vector<uint32_t> const& v)
            {
                std::string out;
                for (size_t i = 0; i < v.size(); ++i)
                {
                    if (i)
                        out.push_back(',');
                    out += std::to_string(v[i]);
                }
                return out;
            }

            struct LootStat
            {
                double chance = 0.0;
                int64_t groupId = 0;
                int64_t questRequired = 0;
                int64_t minCount = 1;
                int64_t maxCount = 1;
                bool direct = false;
            };

            //By leewheel 20261228 掉落反查内存倒排索引缓存（解决 Item/Reference/Data1/lootid 无索引列反复全表扫导致每单 3~20 秒慢查询问题）
            //本缓存只允许在后台 worker 或 HTTP 工具线程加载与读取，严禁在世界线程同步加载；10 分钟 TTL 自动过期重载
            struct LootRowLite
            {
                uint32_t entry = 0;
                uint32_t item = 0;
                uint32_t reference = 0;
                double chance = 0.0;
                int64_t groupId = 0;
                int64_t questRequired = 0;
                int64_t minCount = 1;
                int64_t maxCount = 1;
            };

            struct LootTableIndex
            {
                std::unordered_map<uint32_t, std::vector<LootRowLite>> byItem;
                std::unordered_map<uint32_t, std::vector<LootRowLite>> byRef;
            };

            struct GoMemRow
            {
                uint32_t entry = 0;
                std::string nameEn;
            };

            struct LootCacheData
            {
                bool ready = false;
                uint64_t loadedAtMs = 0;
                LootTableIndex cr, go, item;
                std::unordered_map<uint32_t, std::vector<uint32_t>> refGroupByItem; // 组内含物品的 reference Entry 列表
                std::unordered_map<uint32_t, std::vector<uint32_t>> refParentByChild; // 子组号 Reference -> 父组 Entry 列表
                std::unordered_map<uint32_t, std::vector<uint32_t>> crByLootId;      // lootid -> creature entry 列表
                std::unordered_map<uint32_t, std::vector<GoMemRow>> goByData1;       // Data1 -> GO 候选列表
            };

            std::mutex g_lootCacheMutex;
            LootCacheData g_lootCache;

            uint64_t SteadyMsLoot()
            {
                return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
                    std::chrono::steady_clock::now().time_since_epoch()).count());
            }

            bool LoadLootTableRows(char const* table, LootTableIndex& idx)
            {
                QueryResult r = WorldDatabase.Query(
                    std::string("SELECT `Entry`, `Item`, `Reference`, `Chance`, `GroupId`, `QuestRequired`, `MinCount`, `MaxCount` FROM `") + table + "`");
                if (!r)
                    return false;
                do
                {
                    Field* f = r->Fetch();
                    LootRowLite row;
                    row.entry = static_cast<uint32_t>(FieldI64(f[0]));
                    row.item = static_cast<uint32_t>(FieldI64(f[1]));
                    row.reference = static_cast<uint32_t>(FieldI64(f[2]));
                    row.chance = std::strtod(FieldStr(f[3]).c_str(), nullptr);
                    row.groupId = FieldI64(f[4]);
                    row.questRequired = FieldI64(f[5]);
                    row.minCount = FieldI64(f[6]);
                    row.maxCount = FieldI64(f[7]);
                    if (row.item)
                        idx.byItem[row.item].push_back(row);
                    if (row.reference)
                        idx.byRef[row.reference].push_back(row);
                } while (r->NextRow());
                return true;
            }

            bool EnsureLootCacheLoaded()
            {
                std::lock_guard<std::mutex> lock(g_lootCacheMutex);
                uint64_t const nowMs = SteadyMsLoot();
                if (g_lootCache.ready && nowMs - g_lootCache.loadedAtMs < 600000ULL)
                    return true;

                LootCacheData fresh;
                if (!LoadLootTableRows("creature_loot_template", fresh.cr))
                    return false;
                if (!LoadLootTableRows("gameobject_loot_template", fresh.go))
                    return false;
                if (!LoadLootTableRows("item_loot_template", fresh.item))
                    return false;

                if (QueryResult rr = WorldDatabase.Query("SELECT `Entry`, `Item`, `Reference` FROM `reference_loot_template`"))
                    do
                    {
                        Field* f = rr->Fetch();
                        uint32_t const entry = static_cast<uint32_t>(FieldI64(f[0]));
                        uint32_t const item = static_cast<uint32_t>(FieldI64(f[1]));
                        uint32_t const ref = static_cast<uint32_t>(FieldI64(f[2]));
                        if (item)
                            fresh.refGroupByItem[item].push_back(entry);
                        if (ref)
                            fresh.refParentByChild[ref].push_back(entry);
                    } while (rr->NextRow());
                else
                    return false;

                if (QueryResult cr = WorldDatabase.Query("SELECT `entry`, `lootid` FROM `creature_template` WHERE `lootid` > 0"))
                    do
                    {
                        Field* f = cr->Fetch();
                        uint32_t const entry = static_cast<uint32_t>(FieldI64(f[0]));
                        uint32_t const lootId = static_cast<uint32_t>(FieldI64(f[1]));
                        fresh.crByLootId[lootId].push_back(entry);
                    } while (cr->NextRow());
                else
                    return false;

                if (QueryResult go = WorldDatabase.Query("SELECT `entry`, `Data1`, `name` FROM `gameobject_template` WHERE `Data1` > 0"))
                    do
                    {
                        Field* f = go->Fetch();
                        uint32_t const entry = static_cast<uint32_t>(FieldI64(f[0]));
                        uint32_t const d1 = static_cast<uint32_t>(FieldI64(f[1]));
                        fresh.goByData1[d1].push_back(GoMemRow{ entry, FieldStr(f[2]) });
                    } while (go->NextRow());
                else
                    return false;

                fresh.ready = true;
                fresh.loadedAtMs = nowMs;
                g_lootCache = std::move(fresh);
                return true;
            }

            // 纯内存等价原 FindLootIdsContainingItem（0 SQL）
            std::vector<uint32_t> FindLootIdsMem(LootTableIndex const& idx, uint32_t itemId,
                std::unordered_map<uint32_t, std::vector<uint32_t>> const& refGroupByItem,
                std::unordered_map<uint32_t, std::vector<uint32_t>> const& refParentByChild,
                std::unordered_set<uint32_t>& directIds)
            {
                std::unordered_set<uint32_t> lootIdSet;
                directIds.clear();

                if (auto it = idx.byItem.find(itemId); it != idx.byItem.end())
                    for (auto const& row : it->second)
                    {
                        lootIdSet.insert(row.entry);
                        directIds.insert(row.entry);
                    }

                std::unordered_set<uint32_t> allRefIds;
                std::vector<uint32_t> frontier;
                if (auto it = refGroupByItem.find(itemId); it != refGroupByItem.end())
                    for (uint32_t ref : it->second)
                        if (ref && allRefIds.insert(ref).second)
                            frontier.push_back(ref);

                for (int depth = 0; depth < 4 && !frontier.empty() && allRefIds.size() < 800; ++depth)
                {
                    std::vector<uint32_t> nextFrontier;
                    for (uint32_t childRef : frontier)
                    {
                        auto it = refParentByChild.find(childRef);
                        if (it == refParentByChild.end())
                            continue;
                        for (uint32_t parentRef : it->second)
                            if (parentRef && allRefIds.size() < 800 && allRefIds.insert(parentRef).second)
                            {
                                nextFrontier.push_back(parentRef);
                                frontier.push_back(parentRef);
                            }
                    }
                    frontier = std::move(nextFrontier);
                }

                for (uint32_t ref : allRefIds)
                {
                    auto it = idx.byRef.find(ref);
                    if (it != idx.byRef.end())
                        for (auto const& row : it->second)
                            lootIdSet.insert(row.entry);
                }

                std::vector<uint32_t> result(lootIdSet.begin(), lootIdSet.end());
                std::sort(result.begin(), result.end());
                return result;
            }

            // 纯内存等价原 FetchItemRowsForLootIds（0 SQL，保持同 lootId 多行 chance 累加）
            std::unordered_map<uint32_t, LootStat> FetchItemStatsMem(LootTableIndex const& idx, uint32_t itemId,
                std::vector<uint32_t> const& lootIds)
            {
                std::unordered_set<uint32_t> want(lootIds.begin(), lootIds.end());
                std::unordered_map<uint32_t, LootStat> out;
                auto it = idx.byItem.find(itemId);
                if (it == idx.byItem.end())
                    return out;
                for (auto const& row : it->second)
                {
                    if (!want.count(row.entry))
                        continue;
                    auto pos = out.find(row.entry);
                    if (pos != out.end())
                        pos->second.chance += row.chance;
                    else
                    {
                        LootStat s;
                        s.chance = row.chance;
                        s.groupId = row.groupId;
                        s.questRequired = row.questRequired;
                        s.minCount = row.minCount;
                        s.maxCount = row.maxCount;
                        out[row.entry] = s;
                    }
                }
                return out;
            }
            //End By leewheel

            Json BuildMapSpawnStats(std::string const& table, std::vector<uint32_t> const& templateIds, uint32_t mapId, float px, float py)
            {
                // table 仅为内部固定的 creature / gameobject
                Json stats = Json::Object();
                if (templateIds.empty())
                    return stats;
                std::unordered_map<uint32_t, int64_t> counts;
                std::unordered_map<uint32_t, double> minDistSq;

                for (size_t base = 0; base < templateIds.size(); base += 150)
                {
                    size_t const end = std::min(templateIds.size(), base + 150);
                    std::vector<uint32_t> chunk(templateIds.begin() + base, templateIds.begin() + end);
                    std::string sql = "SELECT `id`, COUNT(*) FROM `" + table + "` WHERE `id` IN (" + JoinUInts(chunk) + ")";
                    if (mapId)
                        sql += " AND `map` = " + std::to_string(mapId);
                    sql += " GROUP BY `id`";
                    if (QueryResult r = WorldDatabase.Query(sql))
                        do
                        {
                            Field* f = r->Fetch();
                            counts[static_cast<uint32_t>(FieldI64(f[0]))] = FieldI64(f[1]);
                        } while (r->NextRow());

                    std::string coordSql = "SELECT `id`, `position_x`, `position_y` FROM `" + table + "` WHERE `id` IN (" + JoinUInts(chunk) + ")";
                    if (mapId)
                        coordSql += " AND `map` = " + std::to_string(mapId);
                    coordSql += " LIMIT 400";
                    if (QueryResult r = WorldDatabase.Query(coordSql))
                        do
                        {
                            Field* f = r->Fetch();
                            uint32_t const id = static_cast<uint32_t>(FieldI64(f[0]));
                            double const dx = std::strtod(FieldStr(f[1]).c_str(), nullptr) - static_cast<double>(px);
                            double const dy = std::strtod(FieldStr(f[2]).c_str(), nullptr) - static_cast<double>(py);
                            double const d2 = dx * dx + dy * dy;
                            auto it = minDistSq.find(id);
                            if (it == minDistSq.end() || d2 < it->second)
                                minDistSq[id] = d2;
                        } while (r->NextRow());
                }

                Json entries = Json::Array();
                for (uint32_t id : templateIds)
                    if (counts.count(id) || !mapId)
                    {
                        Json e = Json::Object();
                        e.Set("id", static_cast<int64_t>(id));
                        e.Set("spawns" + std::string(mapId ? "OnPlayerMap" : "Total"), counts.count(id) ? counts[id] : 0);
                        if (minDistSq.count(id))
                            e.Set("nearestSampleDistance2d", std::round(std::sqrt(minDistSq[id]) * 10.0) / 10.0);
                        entries.Push(std::move(e));
                    }
                stats.Set("entries", std::move(entries));
                return stats;
            }
        }

        //By leewheel 20261228 使用内存倒排缓存执行掉落反查：锁内只取小候选快照，锁外再查中文名与刷新统计，绝不持锁发 SQL
        Json FindLootSourcesForItem(uint32_t itemId, uint32_t mapId, float px, float py, float pz)
        {
            (void)pz;
            Json out = Json::Object();
            out.Set("item", static_cast<int64_t>(itemId));

            bool const cacheOk = EnsureLootCacheLoaded();
            if (!cacheOk)
                out.Set("lootCacheDegraded", true);

            std::unordered_set<uint32_t> crDirect, goDirect, itemDirect;
            std::vector<uint32_t> crLootIds, goLootIds, itemLootIds;
            std::unordered_map<uint32_t, LootStat> crStats, goStats, itemStats;
            std::vector<std::pair<uint32_t, uint32_t>> topCr; // (lootId, creatureEntry)，最多 40 个
            struct GoCand { uint32_t entry; uint32_t lootId; std::string nameEn; };
            std::vector<GoCand> goCands;                     // 最多 40 个
            std::vector<uint32_t> topItemContainers;         // 最多 30 个

            if (cacheOk)
            {
                std::lock_guard<std::mutex> lock(g_lootCacheMutex);
                // 检查 TTL 期间是否其它线程已重载；若刚过期失败则重试一次已在 Ensure 完成
                crLootIds = FindLootIdsMem(g_lootCache.cr, itemId, g_lootCache.refGroupByItem, g_lootCache.refParentByChild, crDirect);
                goLootIds = FindLootIdsMem(g_lootCache.go, itemId, g_lootCache.refGroupByItem, g_lootCache.refParentByChild, goDirect);
                itemLootIds = FindLootIdsMem(g_lootCache.item, itemId, g_lootCache.refGroupByItem, g_lootCache.refParentByChild, itemDirect);

                crStats = FetchItemStatsMem(g_lootCache.cr, itemId, crLootIds);
                goStats = FetchItemStatsMem(g_lootCache.go, itemId, goLootIds);
                itemStats = FetchItemStatsMem(g_lootCache.item, itemId, itemLootIds);

                std::unordered_set<uint32_t> const crLootSet(crLootIds.begin(), crLootIds.end());
                for (auto const& kv : g_lootCache.crByLootId)
                {
                    if (!crLootSet.count(kv.first))
                        continue;
                    for (uint32_t cEntry : kv.second)
                    {
                        if (topCr.size() >= 40)
                            break;
                        topCr.emplace_back(kv.first, cEntry);
                    }
                    if (topCr.size() >= 40)
                        break;
                }

                std::unordered_set<uint32_t> const goLootIdSet(goLootIds.begin(), goLootIds.end());
                for (uint32_t lid : goLootIds)
                {
                    auto it = g_lootCache.goByData1.find(lid);
                    if (it == g_lootCache.goByData1.end())
                        continue;
                    for (GoMemRow const& gr : it->second)
                    {
                        if (goCands.size() >= 40)
                            break;
                        GameObjectTemplate const* gt = sObjectMgr->GetGameObjectTemplate(gr.entry);
                        if (!gt || !goLootIdSet.count(gt->GetLootId()))
                            continue;
                        goCands.push_back(GoCand{ gr.entry, gt->GetLootId(), gr.nameEn });
                    }
                    if (goCands.size() >= 40)
                        break;
                }

                for (size_t i = 0; i < itemLootIds.size() && topItemContainers.size() < 30; ++i)
                    topItemContainers.push_back(itemLootIds[i]);
            }

            std::vector<uint32_t> crEntries;
            for (auto const& p : topCr)
                if (std::find(crEntries.begin(), crEntries.end(), p.second) == crEntries.end())
                    crEntries.push_back(p.second);
            auto crNames = LoadZhNames(3, crEntries);
            Json spawnStatsCr = BuildMapSpawnStats("creature", crEntries, mapId, px, py);

            Json crSources = Json::Array();
            for (auto const& p : topCr)
            {
                uint32_t const lootId = p.first;
                uint32_t const cEntry = p.second;
                LootStat st = crStats.count(lootId) ? crStats[lootId] : LootStat{};
                Json row = Json::Object();
                row.Set("entry", static_cast<int64_t>(cEntry));
                row.Set("lootId", static_cast<int64_t>(lootId));
                row.Set("nameZh", crNames.count(cEntry) ? crNames[cEntry] : std::string());
                row.Set("chance", st.chance);
                row.Set("groupId", st.groupId);
                row.Set("questRequired", st.questRequired);
                row.Set("minCount", st.minCount);
                row.Set("maxCount", st.maxCount);
                row.Set("viaReference", crDirect.count(lootId) ? false : true);
                if (Json const* entries = spawnStatsCr.Find("entries"))
                    for (Json const& e : entries->Items())
                        if (static_cast<uint32_t>(e.GetInt("id", 0)) == cEntry)
                        {
                            row.Set("spawnCount", e.GetInt("spawnsOnPlayerMap", e.GetInt("spawnsTotal", 0)));
                            if (Json const* nd = e.Find("nearestSampleDistance2d"))
                                row.Set("nearestSampleDistance2d", *nd);
                        }
                crSources.Push(std::move(row));
            }
            out.Set("creatureSources", std::move(crSources));

            std::vector<uint32_t> goEntries;
            for (GoCand const& c : goCands)
                if (std::find(goEntries.begin(), goEntries.end(), c.entry) == goEntries.end())
                    goEntries.push_back(c.entry);
            auto goNames = LoadZhNames(2, goEntries);
            Json spawnStatsGo = BuildMapSpawnStats("gameobject", goEntries, mapId, px, py);

            Json goSources = Json::Array();
            for (GoCand const& c : goCands)
            {
                LootStat st = goStats.count(c.lootId) ? goStats[c.lootId] : LootStat{};
                Json row = Json::Object();
                row.Set("entry", static_cast<int64_t>(c.entry));
                row.Set("lootId", static_cast<int64_t>(c.lootId));
                row.Set("nameZh", goNames.count(c.entry) ? goNames[c.entry] : c.nameEn);
                row.Set("chance", st.chance);
                row.Set("groupId", st.groupId);
                row.Set("questRequired", st.questRequired);
                row.Set("minCount", st.minCount);
                row.Set("maxCount", st.maxCount);
                row.Set("viaReference", goDirect.count(c.lootId) ? false : true);
                if (Json const* entries = spawnStatsGo.Find("entries"))
                    for (Json const& e : entries->Items())
                        if (static_cast<uint32_t>(e.GetInt("id", 0)) == c.entry)
                        {
                            row.Set("spawnCount", e.GetInt("spawnsOnPlayerMap", e.GetInt("spawnsTotal", 0)));
                            if (Json const* nd = e.Find("nearestSampleDistance2d"))
                                row.Set("nearestSampleDistance2d", *nd);
                        }
                goSources.Push(std::move(row));
            }
            out.Set("gameobjectSources", std::move(goSources));

            auto itemNames = LoadZhNames(1, topItemContainers);
            Json itemSources = Json::Array();
            for (uint32_t containerEntry : topItemContainers)
            {
                LootStat st = itemStats.count(containerEntry) ? itemStats[containerEntry] : LootStat{};
                Json row = Json::Object();
                row.Set("itemEntry", static_cast<int64_t>(containerEntry));
                row.Set("nameZh", itemNames.count(containerEntry) ? itemNames[containerEntry] : std::string());
                row.Set("chance", st.chance);
                row.Set("groupId", st.groupId);
                row.Set("questRequired", st.questRequired);
                row.Set("viaReference", itemDirect.count(containerEntry) ? false : true);
                itemSources.Push(std::move(row));
            }
            out.Set("itemContainerSources", std::move(itemSources));
            out.Set("totalLootIdsFound", static_cast<int64_t>(crLootIds.size() + goLootIds.size() + itemLootIds.size()));
            return out;
        }
        //End By leewheel

        Json BuildQuestDiagnose(uint32_t questId, uint32_t charGuid, uint32_t mapId, float px, float py, float pz)
        {
            Json out = Json::Object();
            out.Set("questId", static_cast<int64_t>(questId));

            QueryResult qr = WorldDatabase.Query(
                "SELECT `ID`, `LogTitle`, `QuestLevel`, `MinLevel`, `QuestSortID`, `Flags`, `RewardMoney`, "
                "`RequiredNpcOrGo1`, `RequiredNpcOrGo2`, `RequiredNpcOrGo3`, `RequiredNpcOrGo4`, "
                "`RequiredNpcOrGoCount1`, `RequiredNpcOrGoCount2`, `RequiredNpcOrGoCount3`, `RequiredNpcOrGoCount4`, "
                "`RequiredItemId1`, `RequiredItemId2`, `RequiredItemId3`, `RequiredItemId4`, `RequiredItemId5`, `RequiredItemId6`, "
                "`RequiredItemCount1`, `RequiredItemCount2`, `RequiredItemCount3`, `RequiredItemCount4`, `RequiredItemCount5`, `RequiredItemCount6`, "
                "`ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4` FROM `quest_template` WHERE `ID` = " + std::to_string(questId) + " LIMIT 1");
            if (!qr)
            {
                out.Set("found", false);
                return out;
            }
            out.Set("found", true);
            Field* f = qr->Fetch();
            int64_t const qLevel = FieldI64(f[2]);
            int64_t const minLevel = FieldI64(f[3]);

            std::string titleEn = FieldStr(f[1]);
            auto zhTitles = LoadZhNames(0, { questId });
            std::string const titleZh = zhTitles.count(questId) ? zhTitles[questId] : titleEn;
            out.Set("titleEn", titleEn);
            out.Set("titleZh", titleZh);
            out.Set("questLevel", qLevel);
            out.Set("minLevel", minLevel);
            out.Set("questSortId", FieldI64(f[4]));
            out.Set("flags", FieldI64(f[5]));
            out.Set("rewardMoneyCopper", FieldI64(f[6]));

            Json zhObjTexts = Json::Array();
            if (QueryResult loc = WorldDatabase.Query(
                    "SELECT `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `Objectives`, `Details` "
                    "FROM `quest_template_locale` WHERE `ID` = " + std::to_string(questId) + " AND `locale` = 'zhCN' LIMIT 1"))
            {
                Field* lf = loc->Fetch();
                for (int i = 0; i < 4; ++i)
                    if (!FieldStr(lf[i]).empty())
                        zhObjTexts.Push(FieldStr(lf[i]));
                if (!FieldStr(lf[4]).empty())
                    out.Set("objectivesZh", FieldStr(lf[4]));
            }
            out.Set("objectiveTextsZh", std::move(zhObjTexts));

            // 收集目标 ID 批量查名
            std::vector<uint32_t> npcIds, goIds, itemIds;
            for (int i = 0; i < 4; ++i)
            {
                int64_t const t = FieldI64(f[7 + i]);
                if (t > 0)
                    npcIds.push_back(static_cast<uint32_t>(t));
                else if (t < 0)
                    goIds.push_back(static_cast<uint32_t>(-t));
            }
            for (int i = 0; i < 6; ++i)
            {
                int64_t const it = FieldI64(f[15 + i]);
                if (it != 0)
                    itemIds.push_back(static_cast<uint32_t>(it));
            }

            auto npcZh = LoadZhNames(3, npcIds);
            auto goZh = LoadZhNames(2, goIds);
            auto itemZh = LoadZhNames(1, itemIds);
            std::unordered_map<uint32_t, std::string> npcEn, goEn;
            if (!npcIds.empty())
                if (QueryResult r = WorldDatabase.Query("SELECT `entry`, `name` FROM `creature_template` WHERE `entry` IN (" + JoinUInts(npcIds) + ")"))
                    do
                    {
                        Field* nf = r->Fetch();
                        uint32_t const id = static_cast<uint32_t>(FieldI64(nf[0]));
                        npcEn[id] = FieldStr(nf[1]);
                    } while (r->NextRow());
            if (!goIds.empty())
                if (QueryResult r = WorldDatabase.Query("SELECT `entry`, `name` FROM `gameobject_template` WHERE `entry` IN (" + JoinUInts(goIds) + ")"))
                    do
                    {
                        Field* gf = r->Fetch();
                        uint32_t const id = static_cast<uint32_t>(FieldI64(gf[0]));
                        goEn[id] = FieldStr(gf[1]);
                    } while (r->NextRow());

            // 离线/任务状态表进度
            std::unordered_map<int, int64_t> mobProg, itemProg;
            bool inProgress = false;
            int64_t statusVal = 0, exploredVal = 0;
            if (charGuid)
            {
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `status`, `explored`, `mobcount1`, `mobcount2`, `mobcount3`, `mobcount4`, "
                        "`itemcount1`, `itemcount2`, `itemcount3`, `itemcount4`, `itemcount5`, `itemcount6` "
                        "FROM `character_queststatus` WHERE `guid` = " + std::to_string(charGuid) + " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                {
                    Field* qf = r->Fetch();
                    inProgress = true;
                    statusVal = FieldI64(qf[0]);
                    exploredVal = FieldI64(qf[1]);
                    for (int i = 0; i < 4; ++i)
                        mobProg[i] = FieldI64(qf[2 + i]);
                    for (int i = 0; i < 6; ++i)
                        itemProg[i] = FieldI64(qf[6 + i]);
                }
                bool rewarded = false;
                if (QueryResult r = CharacterDatabase.Query(
                        "SELECT `active` FROM `character_queststatus_rewarded` WHERE `guid` = " + std::to_string(charGuid) +
                        " AND `quest` = " + std::to_string(questId) + " LIMIT 1"))
                    rewarded = true;
                out.Set("rewarded", rewarded);
            }

            Json objectives = Json::Array();
            for (int i = 0; i < 4; ++i)
            {
                int64_t const target = FieldI64(f[7 + i]);
                if (!target)
                    continue;
                int64_t const need = FieldI64(f[11 + i]);
                uint32_t const id = static_cast<uint32_t>(target > 0 ? target : -target);
                Json o = Json::Object();
                o.Set("slot", i + 1);
                o.Set("kind", target > 0 ? "creature" : "gameobject");
                o.Set("entry", static_cast<int64_t>(id));
                o.Set("nameZh", target > 0 ? (npcZh.count(id) ? npcZh[id] : std::string()) : (goZh.count(id) ? goZh[id] : std::string()));
                o.Set("nameEn", target > 0 ? (npcEn.count(id) ? npcEn[id] : std::string()) : (goEn.count(id) ? goEn[id] : std::string()));
                o.Set("requiredCount", need);
                o.Set("progressCount", mobProg.count(i) ? mobProg[i] : 0);
                objectives.Push(std::move(o));
            }
            out.Set("objectivesNpcOrGo", std::move(objectives));

            Json reqItems = Json::Array();
            for (int i = 0; i < 6; ++i)
            {
                int64_t const item = FieldI64(f[15 + i]);
                if (!item)
                    continue;
                uint32_t const itemId = static_cast<uint32_t>(item);
                Json it = Json::Object();
                it.Set("slot", i + 1);
                it.Set("item", static_cast<int64_t>(itemId));
                it.Set("itemNameZh", itemZh.count(itemId) ? itemZh[itemId] : std::string());
                it.Set("requiredCount", FieldI64(f[21 + i]));
                it.Set("questItemProgressCount", itemProg.count(i) ? itemProg[i] : 0);
                if (charGuid)
                {
                    int64_t ownedCount = 0;
                    if (QueryResult r = CharacterDatabase.Query(
                            "SELECT COALESCE(SUM(`count`), 0) FROM `item_instance` WHERE `owner_guid` = " + std::to_string(charGuid) +
                            " AND `itemEntry` = " + std::to_string(itemId)))
                        ownedCount = FieldI64(r->Fetch()[0]);
                    it.Set("ownedItemInstanceCount", ownedCount);
                }
                it.Set("lootSources", FindLootSourcesForItem(itemId, mapId, px, py, pz));
                reqItems.Push(std::move(it));
            }
            out.Set("requiredItems", std::move(reqItems));
            out.Set("inQuestStatusTable", inProgress);
            out.Set("characterQuestStatus", statusVal);
            out.Set("explored", exploredVal != 0);
            return out;
        }
    }
}
