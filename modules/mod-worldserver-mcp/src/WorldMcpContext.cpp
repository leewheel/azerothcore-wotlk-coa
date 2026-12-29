#include "WorldMcpContext.h"
#include "WorldMcpRuntime.h"

#include "Creature.h"
#include "DatabaseEnv.h"
#include "GameObject.h"
#include "GameObjectData.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "Map.h"
#include "MapMgr.h"
#include "ObjectAccessor.h"
#include "ObjectGuid.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "CellImpl.h"

#include <algorithm>
#include <cmath>
#include <memory>
#include <shared_mutex>
#include <vector>

//By leewheel 20261226 玩家反馈世界线程现场采集与位置高度复核实现（本文件内绝不写 SQL 查询，除后台专用标记函数）
//End By leewheel
namespace WorldMcp
{
    namespace Context
    {
        namespace
        {
            double Round3(float v)
            {
                return std::round(static_cast<double>(v) * 1000.0) / 1000.0;
            }

            bool ValidHeight(float h)
            {
                return h > -1000.0f;
            }

            std::string GoStateName(uint32 state)
            {
                switch (state)
                {
                    case 0: return "GO_READY";
                    case 1: return "GO_ACTIVATED";
                    case 2: return "GO_STATE_ACTIVE_ALTERNATIVE";
                    case 3: return "GO_STATE_READY_ALTERNATIVE";
                    default: return "UNKNOWN";
                }
            }

            bool IsWmoInteriorAt(Map const* map, uint32 phaseMask, float x, float y, float z, uint32& outMogpFlags)
            {
                outMogpFlags = 0;
                if (!map)
                    return false;
                int32 adtId = 0, rootId = 0, groupId = 0;
                bool const ok = map->GetAreaInfo(phaseMask, x, y, z, outMogpFlags, adtId, rootId, groupId);
                return ok && ((outMogpFlags & 0x2000U) != 0);
            }

            // 世界线程上给出一个坐标的周边 GameObject 采集（供玩家快照与 placement_check 共用）
            std::vector<std::pair<float, GameObject*>> CollectNearbyGameObjects(WorldObject const* center, Map* map, float radius, size_t maxCount)
            {
                struct RangeCheck
                {
                    WorldObject const* ref;
                    float maxDist;
                    bool operator()(GameObject* go) const
                    {
                        return go && go->IsInWorld() && ref->IsWithinDist(go, maxDist, false);
                    }
                };

                float searchRadius = radius;
                std::vector<std::pair<float, GameObject*>> result;
                for (int attempt = 0; attempt < 2; ++attempt)
                {
                    std::list<GameObject*> list;
                    RangeCheck check{ center, searchRadius };
                    Acore::GameObjectListSearcher<RangeCheck> searcher(center, list, check);
                    Cell::VisitObjects(center, searcher, searchRadius);
                    result.clear();
                    for (GameObject* go : list)
                        if (go && go->IsInWorld())
                            result.emplace_back(go->GetDistance(center), go);
                    if (!result.empty() || searchRadius >= 80.0f)
                        break;
                    // 40 码内没有物件时自动扩大到最多 80 码补一轮
                    searchRadius = std::min(80.0f, std::max(80.0f, radius * 2.0f));
                }

                std::sort(result.begin(), result.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
                if (result.size() > maxCount)
                    result.resize(maxCount);
                return result;
            }

            Json BuildGoJsonOnWorld(Map* map, GameObject const* go, float playerX, float playerY, float playerZ, float dist, uint32 playerPhase)
            {
                Json j = Json::Object();
                uint32 const entry = go->GetEntry();
                float const gx = go->GetPositionX();
                float const gy = go->GetPositionY();
                float const gz = go->GetPositionZ();
                GameObjectTemplate const* info = go->GetGOInfo();

                j.Set("entry", static_cast<int64_t>(entry));
                j.Set("spawnGuid", static_cast<int64_t>(go->GetSpawnId()));
                j.Set("runtimeGuid", static_cast<int64_t>(go->GetGUID().GetCounter()));
                j.Set("guidString", go->GetGUID().ToString());
                j.Set("nameEn", std::string(info ? info->name : ""));
                j.Set("type", static_cast<int64_t>(info ? info->type : 0));
                j.Set("displayId", static_cast<int64_t>(info ? info->displayId : 0));
                j.Set("size", Round3(info ? info->size : 1.0f));
                uint32 const scriptId = go->GetScriptId();
                std::string const scriptName = scriptId ? std::string(sObjectMgr->GetScriptName(scriptId)) : std::string();
                j.Set("scriptName", scriptName);
                j.Set("aiName", std::string(info && !info->AIName.empty() ? info->AIName : ""));
                j.Set("isWorldforgedPickup", scriptName == "worldforged_pickup");

                j.Set("x", Round3(gx));
                j.Set("y", Round3(gy));
                j.Set("z", Round3(gz));
                j.Set("o", Round3(go->GetOrientation()));
                j.Set("stationaryX", Round3(go->GetStationaryX()));
                j.Set("stationaryY", Round3(go->GetStationaryY()));
                j.Set("stationaryZ", Round3(go->GetStationaryZ()));
                j.Set("distance3d", Round3(dist));
                j.Set("horizontalDistance", Round3(std::sqrt((gx - playerX) * (gx - playerX) + (gy - playerY) * (gy - playerY))));
                j.Set("dzFromPlayer", Round3(gz - playerZ));

                uint32 const phaseMask = go->GetPhaseMask();
                j.Set("phaseMask", static_cast<int64_t>(phaseMask));
                j.Set("samePhaseHint", (phaseMask & playerPhase) != 0 || playerPhase == 0);
                uint32 const goState = static_cast<uint32>(go->GetGoState());
                j.Set("goState", static_cast<int64_t>(goState));
                j.Set("goStateName", GoStateName(goState));
                j.Set("isInWorld", go->IsInWorld());
                j.Set("lootId", static_cast<int64_t>(info ? info->GetLootId() : 0));

                float const terrainZ = map ? map->GetGridHeight(gx, gy) : 0.0f;
                float const floorZ = map ? map->GetHeight(gx, gy, gz + 1.5f, true, 50.0f) : 0.0f;
                uint32 mogp = 0;
                bool const interior = IsWmoInteriorAt(map, phaseMask, gx, gy, gz, mogp);
                j.Set("mogpFlags", static_cast<int64_t>(mogp));
                j.Set("wmoInterior", interior);

                std::string hint = "unflagged";
                if (!ValidHeight(terrainZ))
                {
                    j.Set("terrainHeight", Json());
                    j.Set("zMinusTerrain", Json());
                    hint = "no_terrain_data";
                }
                else
                {
                    double const dzTerrain = static_cast<double>(gz) - static_cast<double>(terrainZ);
                    j.Set("terrainHeight", Round3(terrainZ));
                    j.Set("zMinusTerrain", Round3(static_cast<float>(dzTerrain)));
                    if (dzTerrain < -3.0 && !interior)
                        hint = "possibly_buried_or_interior";
                }

                if (!ValidHeight(floorZ))
                {
                    j.Set("floorHeight", Json());
                    j.Set("zMinusFloor", Json());
                }
                else
                {
                    double const dzFloor = static_cast<double>(gz) - static_cast<double>(floorZ);
                    j.Set("floorHeight", Round3(floorZ));
                    j.Set("zMinusFloor", Round3(static_cast<float>(dzFloor)));
                    Json const* ztPtr = j.Find("zMinusTerrain");
                if (dzFloor > 2.5 && hint == "unflagged" &&
                        (ztPtr && ztPtr->IsNumber() && ztPtr->AsDouble() > 2.5))
                        hint = "possibly_floating";
                }
                j.Set("placementHint", hint);
                return j;
            }

            // 结束匿名命名空间辅助函数
        }

        std::string CleanChatText(std::string const& raw)
        {
            // 去掉 WoW 超链接的颜色与管道标签，保留链接内的可读显示文字
            std::string out;
            out.reserve(raw.size());
            for (size_t i = 0; i < raw.size();)
            {
                if (raw[i] == '|' && i + 1 < raw.size())
                {
                    char const next = raw[i + 1];
                    if (next == 'c') // |cffrrggbb
                    {
                        i += 10;
                        continue;
                    }
                    if (next == 'r')
                    {
                        i += 2;
                        continue;
                    }
                    if (next == 'H')
                    {
                        size_t const hEnd = raw.find("|h", i + 2);
                        if (hEnd == std::string::npos)
                            break;
                        i = hEnd + 2;
                        continue;
                    }
                    if (next == 'h')
                    {
                        i += 2;
                        continue;
                    }
                    i += 2;
                    continue;
                }
                if (raw[i] != '\r' && raw[i] != '\n' && static_cast<unsigned char>(raw[i]) >= 0x20)
                    out.push_back(raw[i]);
                ++i;
            }
            // 去首尾空格与压缩连续空格
            std::string compact;
            compact.reserve(out.size());
            bool lastSpace = false;
            for (char c : out)
            {
                bool const sp = (c == ' ' || c == '\t');
                if (sp && lastSpace)
                    continue;
                compact.push_back(sp ? ' ' : c);
                lastSpace = sp;
            }
            size_t b = 0, e = compact.size();
            while (b < e && compact[b] == ' ')
                ++b;
            while (e > b && compact[e - 1] == ' ')
                --e;
            return compact.substr(b, e - b);
        }

        std::string ClassifyCategory(std::string const& text, bool selectedIsGo)
        {
            bool const hasWorldforged = text.find("世界铸造") != std::string::npos || text.find("Worldforged") != std::string::npos ||
                                        text.find("worldforged") != std::string::npos;
            bool const buriedOrFloating = text.find("埋") != std::string::npos || text.find("飘") != std::string::npos ||
                                          text.find("空中") != std::string::npos || text.find("地下") != std::string::npos ||
                                          text.find("位置") != std::string::npos;
            if ((hasWorldforged || selectedIsGo) && buriedOrFloating)
                return "object_placement";
            if (buriedOrFloating && hasWorldforged)
                return "object_placement";

            bool const hasQuest = text.find("任务") != std::string::npos;
            bool const dropIssue = text.find("不掉") != std::string::npos || text.find("没掉") != std::string::npos ||
                                   text.find("掉落") != std::string::npos || text.find("捡不到") != std::string::npos ||
                                   text.find("拾取") != std::string::npos;
            if (hasQuest && dropIssue)
                return "quest_item_drop";
            if (hasQuest)
                return "quest_stuck";
            if (hasWorldforged || buriedOrFloating)
                return "object_placement";
            if (text.find("物品") != std::string::npos)
                return "item_bug";
            return "other";
        }

        Json BuildWorldSnapshot(Player* player, std::string const& rawText, std::string const& cleanText, std::string const& category)
        {
            Json root = Json::Object();
            root.Set("schemaVersion", "2.0");
            root.Set("rawText", rawText);
            root.Set("cleanText", cleanText);
            root.Set("category", category);

            Map* map = player->GetMap();
            float const px = player->GetPositionX();
            float const py = player->GetPositionY();
            float const pz = player->GetPositionZ();
            uint32 const phaseMask = player->GetPhaseMask();
            uint32 const mapId = player->GetMapId();

            Json realm = Json::Object();
            realm.Set("id", static_cast<int64_t>(RealmId()));
            realm.Set("name", RealmName());
            realm.Set("instanceUuid", InstanceUuid());
            root.Set("realm", std::move(realm));

            Json p = Json::Object();
            p.Set("charGuid", static_cast<int64_t>(player->GetGUID().GetCounter()));
            p.Set("guidString", player->GetGUID().ToString());
            p.Set("name", player->GetName());
            p.Set("accountId", static_cast<int64_t>(player->GetSession() ? player->GetSession()->GetAccountId() : 0));
            p.Set("level", static_cast<int64_t>(player->GetLevel()));
            p.Set("raceId", static_cast<int64_t>(player->getRace()));
            p.Set("classId", static_cast<int64_t>(player->getClass()));
            p.Set("teamId", static_cast<int64_t>(player->GetTeamId()));
            p.Set("mapId", static_cast<int64_t>(mapId));
            p.Set("mapName", map ? std::string(map->GetMapName()) : std::string());
            p.Set("instanceId", static_cast<int64_t>(map ? map->GetInstanceId() : 0));
            p.Set("zoneId", static_cast<int64_t>(player->GetZoneId()));
            p.Set("areaId", static_cast<int64_t>(player->GetAreaId()));
            p.Set("x", Round3(px));
            p.Set("y", Round3(py));
            p.Set("z", Round3(pz));
            p.Set("orientation", Round3(player->GetOrientation()));
            p.Set("phaseMask", static_cast<int64_t>(phaseMask));
            p.Set("inCombat", player->IsInCombat());
            p.Set("isDead", player->isDead());
            p.Set("isAlive", player->IsAlive());
            p.Set("gameMaster", player->IsGameMaster());
            root.Set("player", std::move(p));

            // 玩家所在环境高度与室内/水面参考
            Json env = Json::Object();
            float const pTerrain = map ? map->GetGridHeight(px, py) : 0.0f;
            float const pFloor = map ? map->GetHeight(px, py, pz + 2.0f, true, 50.0f) : 0.0f;
            env.Set("terrainValid", ValidHeight(pTerrain));
            if (ValidHeight(pTerrain))
                env.Set("terrainHeight", Round3(pTerrain));
            else
                env.Set("terrainHeight", Json());
            if (ValidHeight(pFloor))
                env.Set("vmapFloorHeight", Round3(pFloor));
            else
                env.Set("vmapFloorHeight", Json());
            uint32 pMogp = 0;
            env.Set("wmoInterior", IsWmoInteriorAt(map, phaseMask, px, py, pz, pMogp));
            env.Set("mogpFlags", static_cast<int64_t>(pMogp));
            env.Set("inWater", map ? map->IsInWater(phaseMask, px, py, pz, 1.0f) : false);
            env.Set("underWater", map ? map->IsUnderWater(phaseMask, px, py, pz, 1.0f) : false);
            root.Set("environmentAtPlayer", std::move(env));

            // 选中目标（优先 UNIT_FIELD_TARGET 解析 GameObject，也兼容当前 Unit 目标）
            Json sel = Json();
            GameObject* targetGo = nullptr;
            if (map)
            {
                ObjectGuid const tGuid = player->GetTarget();
                if (tGuid && tGuid.IsGameObject())
                    targetGo = map->GetGameObject(tGuid);
            }
            Unit* targetUnit = player->GetSelectedUnit();
            if (targetGo && targetGo->IsInWorld())
            {
                sel = BuildGoJsonOnWorld(map, targetGo, px, py, pz, targetGo->GetDistance(player), phaseMask);
                sel.Set("kind", "gameobject");
            }
            else if (targetUnit && targetUnit->IsInWorld())
            {
                sel = Json::Object();
                sel.Set("kind", "unit");
                sel.Set("entry", static_cast<int64_t>(targetUnit->GetEntry()));
                sel.Set("runtimeGuid", static_cast<int64_t>(targetUnit->GetGUID().GetCounter()));
                sel.Set("guidString", targetUnit->GetGUID().ToString());
                sel.Set("nameEn", targetUnit->GetName());
                sel.Set("isAlive", targetUnit->IsAlive());
                sel.Set("x", Round3(targetUnit->GetPositionX()));
                sel.Set("y", Round3(targetUnit->GetPositionY()));
                sel.Set("z", Round3(targetUnit->GetPositionZ()));
                sel.Set("distance3d", Round3(targetUnit->GetDistance(player)));
                Creature* cr = targetUnit->ToCreature();
                if (cr)
                    sel.Set("spawnGuid", static_cast<int64_t>(cr->GetSpawnId()));
            }
            root.Set("selectedTarget", std::move(sel));

            // 周边 GameObject：默认半径内搜不到会自动扩到 80 码一轮
            Settings const settings = GetSettings();
            bool const expanded = (map != nullptr);
            auto nearbyGos = map ? CollectNearbyGameObjects(player, map, settings.goRadius, settings.goMaxCount)
                                 : std::vector<std::pair<float, GameObject*>>{};
            if (map)
            {
                // 判断是否真的发生了扩半径（简单方法：若最大距离超过配置半径即为扩半径结果）
                float maxDist = 0.0f;
                for (auto const& kv : nearbyGos)
                    maxDist = std::max(maxDist, kv.first);
                root.Set("goSearchExpanded", maxDist > settings.goRadius + 0.01f);
            }
            else
                root.Set("goSearchExpanded", expanded);

            Json goArr = Json::Array();
            uint64_t selectedGoRuntime = targetGo ? targetGo->GetGUID().GetCounter() : 0;
            bool selectedGoIncluded = false;
            for (auto const& kv : nearbyGos)
            {
                Json j = BuildGoJsonOnWorld(map, kv.second, px, py, pz, kv.first, phaseMask);
                if (selectedGoRuntime && kv.second->GetGUID().GetCounter() == selectedGoRuntime)
                    selectedGoIncluded = true;
                goArr.Push(std::move(j));
            }
            if (targetGo && targetGo->IsInWorld() && !selectedGoIncluded)
            {
                Json extra = BuildGoJsonOnWorld(map, targetGo, px, py, pz, targetGo->GetDistance(player), phaseMask);
                extra.Set("isSelectedTarget", true);
                goArr.Push(std::move(extra));
            }
            root.Set("nearbyGameObjects", std::move(goArr));

            // 周边生物（帮助判断“任务物品不掉落”打的是哪种怪）
            struct CreatureRangeCheck
            {
                WorldObject const* ref;
                float maxDist;
                bool operator()(Creature* c) const
                {
                    return c && c->IsInWorld() && ref->IsWithinDist(c, maxDist, false);
                }
            };
            std::vector<std::pair<float, Creature*>> crList;
            if (map)
            {
                std::list<Creature*> rawList;
                CreatureRangeCheck ccheck{ player, settings.creatureRadius };
                Acore::CreatureListSearcher<CreatureRangeCheck> csearcher(player, rawList, ccheck);
                Cell::VisitObjects(player, csearcher, settings.creatureRadius);
                for (Creature* c : rawList)
                    if (c && c->IsInWorld())
                        crList.emplace_back(c->GetDistance(player), c);
                std::sort(crList.begin(), crList.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
                if (crList.size() > settings.creatureMaxCount)
                    crList.resize(settings.creatureMaxCount);
            }

            Json crArr = Json::Array();
            for (auto const& kv : crList)
            {
                Creature* c = kv.second;
                Json j = Json::Object();
                j.Set("entry", static_cast<int64_t>(c->GetEntry()));
                j.Set("runtimeGuid", static_cast<int64_t>(c->GetGUID().GetCounter()));
                j.Set("guidString", c->GetGUID().ToString());
                j.Set("spawnGuid", static_cast<int64_t>(c->GetSpawnId()));
                j.Set("nameEn", c->GetName());
                j.Set("isAlive", c->IsAlive());
                j.Set("health", static_cast<int64_t>(c->GetHealth()));
                j.Set("maxHealth", static_cast<int64_t>(c->GetMaxHealth()));
                j.Set("x", Round3(c->GetPositionX()));
                j.Set("y", Round3(c->GetPositionY()));
                j.Set("z", Round3(c->GetPositionZ()));
                j.Set("distance3d", Round3(kv.first));
                j.Set("phaseMask", static_cast<int64_t>(c->GetPhaseMask()));
                j.Set("isSelectedTarget", targetUnit && targetUnit == c);
                crArr.Push(std::move(j));
            }
            root.Set("nearbyCreatures", std::move(crArr));

            // 当前已接任务状态与实时进度（来自内存 QuestStatusMap）
            Json activeQuests = Json::Array();
            size_t count = 0;
            for (auto const& kv : player->getQuestStatusMap())
            {
                if (count >= 50)
                    break;
                QuestStatusData const& qs = kv.second;
                if (qs.Status == QUEST_STATUS_NONE)
                    continue;
                ++count;
                Json q = Json::Object();
                q.Set("questId", static_cast<int64_t>(kv.first));
                q.Set("status", static_cast<int64_t>(static_cast<uint8>(qs.Status)));
                q.Set("statusName", qs.Status == QUEST_STATUS_COMPLETE ? "已完成目标可交" :
                                    (qs.Status == QUEST_STATUS_INCOMPLETE ? "进行中" :
                                    (qs.Status == QUEST_STATUS_FAILED ? "失败" : "其他")));
                q.Set("explored", qs.Explored);
                q.Set("timer", static_cast<int64_t>(qs.Timer));
                q.Set("playerCount", static_cast<int64_t>(qs.PlayerCount));
                Json mobs = Json::Array();
                for (int i = 0; i < 4; ++i)
                    mobs.Push(static_cast<int64_t>(qs.CreatureOrGOCount[i]));
                q.Set("creatureOrGOCount", std::move(mobs));
                Json items = Json::Array();
                for (int i = 0; i < 6; ++i)
                    items.Push(static_cast<int64_t>(qs.ItemCount[i]));
                q.Set("itemCount", std::move(items));
                activeQuests.Push(std::move(q));
            }
            root.Set("activeQuests", std::move(activeQuests));
            return root;
        }

        Json BuildPlacementAtOnWorldThread(uint32_t mapId, uint32_t instanceId, float x, float y, float z,
            float radius, uint64_t spawnGuid, bool& mapLoaded, bool& targetFoundOnline)
        {
            mapLoaded = false;
            targetFoundOnline = false;
            Json out = Json::Object();

            Map* map = nullptr;
            if (spawnGuid)
            {
                // 按 spawnGuid 在已加载地图上反查在线 GameObject（遍历已加载地图，不创建新地图）
                // 先按给定 mapId 查，再给 mapId 为 0 的场景尝试常用公开地图
                std::vector<uint32_t> candidateMaps;
                if (mapId)
                    candidateMaps.push_back(mapId);
                else
                {
                    candidateMaps.push_back(0); candidateMaps.push_back(1);
                    candidateMaps.push_back(530); candidateMaps.push_back(571);
                }
                for (uint32_t mid : candidateMaps)
                {
                    Map* m = sMapMgr->FindMap(mid, instanceId);
                    if (!m)
                        continue;
                    auto& store = m->GetGameObjectBySpawnIdStore();
                    auto range = store.equal_range(static_cast<ObjectGuid::LowType>(spawnGuid));
                    for (auto it = range.first; it != range.second; ++it)
                    {
                        GameObject* go = it->second;
                        if (go && go->IsInWorld())
                        {
                            map = m;
                            x = go->GetPositionX(); y = go->GetPositionY(); z = go->GetPositionZ();
                            mapId = m->GetId();
                            targetFoundOnline = true;
                            break;
                        }
                    }
                    if (targetFoundOnline)
                        break;
                }
            }
            //By leewheel 20261228 修复 mapId=0（东部王国）按坐标查 placement_check 不查地图，以及纯坐标模式周边 GO 为空的问题
            else
            {
                // 无 spawnGuid 时，ToolPlacementCheck 已校验调用方显式传了 mapId（0 为合法大陆地图 ID）
                map = sMapMgr->FindMap(mapId, instanceId);
            }

            if (!map)
            {
                out.Set("mapLoaded", false);
                out.Set("message", "该地图/实例当前未在世界中加载，未主动创建新地图实例；可使用 gameobject 表静态刷新数据复核");
                return out;
            }
            mapLoaded = true;

            out.Set("mapLoaded", true);
            out.Set("mapId", static_cast<int64_t>(map->GetId()));
            out.Set("mapName", std::string(map->GetMapName()));
            out.Set("instanceId", static_cast<int64_t>(map->GetInstanceId()));

            // 直接扫描该地图已加载 GO 的 spawnId store 计算距离，先按半径过滤再排序，避免全图对象进数组
            if (radius <= 0.0f)
                radius = 30.0f;
            if (radius > 100.0f)
                radius = 100.0f;

            std::vector<std::pair<float, GameObject*>> nearList;
            for (auto const& kv : map->GetGameObjectBySpawnIdStore())
                if (kv.second && kv.second->IsInWorld())
                {
                    float const d = kv.second->GetDistance(x, y, z);
                    if (d <= radius)
                        nearList.emplace_back(d, kv.second);
                }
            //End By leewheel

            std::sort(nearList.begin(), nearList.end(), [](auto const& a, auto const& b) { return a.first < b.first; });
            Json arr = Json::Array();
            float sumTerrain = 0.0f;
            size_t terrainCount = 0;
            size_t emitted = 0;
            for (auto const& kv : nearList)
            {
                if (kv.first > radius)
                    continue;
                if (emitted >= 60)
                    break;
                ++emitted;
                Json j = BuildGoJsonOnWorld(map, kv.second, x, y, z, kv.first, 0xFFFFFFFFU);
                arr.Push(std::move(j));
                if (Json const* t = j.Find("terrainHeight"); t && t->IsNumber())
                {
                    sumTerrain += static_cast<float>(t->AsDouble());
                    ++terrainCount;
                }
            }
            out.Set("nearbyGameObjects", std::move(arr));
            out.Set("nearbyGameObjectCount", static_cast<int64_t>(emitted));

            // 参考点自身地形与楼板高度
            Json ref = Json::Object();
            float const tRef = map->GetGridHeight(x, y);
            float const fRef = map->GetHeight(x, y, z + 2.0f, true, 60.0f);
            ref.Set("x", Round3(x)); ref.Set("y", Round3(y)); ref.Set("z", Round3(z));
            if (ValidHeight(tRef))
            {
                ref.Set("terrainHeight", Round3(tRef));
                ref.Set("zMinusTerrain", Round3(z - tRef));
            }
            else
            {
                ref.Set("terrainHeight", Json());
                ref.Set("zMinusTerrain", Json());
            }
            if (ValidHeight(fRef))
            {
                ref.Set("floorHeight", Round3(fRef));
                ref.Set("zMinusFloor", Round3(z - fRef));
            }
            else
            {
                ref.Set("floorHeight", Json());
                ref.Set("zMinusFloor", Json());
            }
            uint32 mogp = 0;
            ref.Set("wmoInterior", IsWmoInteriorAt(map, 0, x, y, z, mogp));
            ref.Set("inWater", map->IsInWater(0, x, y, z, 1.0f));
            out.Set("referencePoint", std::move(ref));
            out.Set("neighborTerrainHeightMean", terrainCount ? Round3(sumTerrain / static_cast<float>(terrainCount)) : 0.0);
            out.Set("targetFoundOnline", targetFoundOnline);
            return out;
        }
    }
}
