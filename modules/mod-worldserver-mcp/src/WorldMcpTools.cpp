#include "WorldMcpTools.h"
#include "WorldMcpJson.h"
#include "WorldMcpRuntime.h"
#include "WorldMcpAuth.h"
#include "WorldMcpExt.h"
//By leewheel 20261226 引入 scope 鉴权与扩展工具集合
//End By leewheel

#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "QueryResult.h"
#include "World.h"
#include "WorldSession.h"
#include "WorldSessionMgr.h"

#include <algorithm>
#include <atomic>
#include <cctype>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <functional>
#include <mutex>
#include <random>
#include <unordered_map>
#include <shared_mutex>
#include <sstream>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>

// By leewheel 2026-12-23 worldserver MCP：JSON-RPC 分发、Streamable HTTP 鉴权与 11 个内置工具
// End By leewheel
namespace WorldMcp
{
    namespace
    {
        constexpr char const* McpServerName = "worldserver-mcp";
        constexpr char const* McpServerVersion = "2.0.0";

        struct ToolError : std::runtime_error
        {
            explicit ToolError(std::string const& message) : std::runtime_error(message) { }
        };

        // ---------------------------------------------------------------- 字符串工具

        std::string ToLower(std::string s)
        {
            for (char& c : s)
                c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
            return s;
        }

        std::string ToUpper(std::string s)
        {
            for (char& c : s)
                c = static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
            return s;
        }

        std::string Trim(std::string const& s)
        {
            size_t begin = 0;
            while (begin < s.size() && std::isspace(static_cast<unsigned char>(s[begin])))
                ++begin;
            size_t end = s.size();
            while (end > begin && std::isspace(static_cast<unsigned char>(s[end - 1])))
                --end;
            return s.substr(begin, end - begin);
        }

        bool StartsWith(std::string const& s, std::string const& prefix)
        {
            return s.size() >= prefix.size() && s.compare(0, prefix.size(), prefix) == 0;
        }

        std::string TruncateText(std::string text, size_t maxBytes)
        {
            if (text.size() <= maxBytes)
                return text;
            size_t pos = maxBytes;
            // 回退到最后一个完整的 UTF-8 字符边界，避免把汉字切一半
            while (pos > 0)
            {
                unsigned char c = static_cast<unsigned char>(text[pos - 1]);
                if ((c & 0x80) == 0)
                    break;
                size_t start = pos - 1;
                while (start > 0 && (static_cast<unsigned char>(text[start]) & 0xC0) == 0x80)
                    --start;
                unsigned char lead = static_cast<unsigned char>(text[start]);
                size_t expected = 1;
                if ((lead & 0xE0) == 0xC0) expected = 2;
                else if ((lead & 0xF0) == 0xE0) expected = 3;
                else if ((lead & 0xF8) == 0xF0) expected = 4;
                if (pos - start >= expected)
                    break;
                pos = start;
            }
            text.resize(pos);
            text += "…（已截断）";
            return text;
        }

        std::string JoinStrings(std::vector<std::string> const& items, std::string const& sep)
        {
            std::string out;
            for (size_t i = 0; i < items.size(); ++i)
            {
                if (i)
                    out += sep;
                out += items[i];
            }
            return out;
        }

        // ---------------------------------------------------------------- 参数读取

        bool TryGetUnsigned(Json const& args, char const* key, uint64_t& out)
        {
            Json const* v = args.Find(key);
            if (!v || v->IsNull())
                return false;
            if (v->IsNumber() || v->IsString())
            {
                int64_t parsed = v->AsInt(-1);
                if (parsed < 0)
                    return false;
                out = static_cast<uint64_t>(parsed);
                return true;
            }
            return false;
        }

        uint64_t ReadLimit(Json const& args, char const* key, uint64_t def, uint64_t maxValue)
        {
            uint64_t v = 0;
            if (TryGetUnsigned(args, key, v))
                return std::clamp<uint64_t>(v, 1, maxValue);
            return def;
        }

        // ---------------------------------------------------------------- 数据库工具

        std::string EscapeSql(std::string const& raw)
        {
            std::string out;
            out.reserve(raw.size() + 8);
            for (char c : raw)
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

        std::string FieldToText(Field const& field)
        {
            if (field.IsNull())
                return std::string();
            return field.Get<std::string>();
        }

        Json FieldToTextOrNull(Field const& field)
        {
            if (field.IsNull())
                return Json();
            return Json(field.Get<std::string>());
        }

        int64_t FieldToInt(Field const& field, int64_t def = 0)
        {
            if (field.IsNull())
                return def;
            std::string const text = field.Get<std::string>();
            if (text.empty())
                return def;
            return std::strtoll(text.c_str(), nullptr, 10);
        }

        double FieldToDouble(Field const& field, double def = 0.0)
        {
            if (field.IsNull())
                return def;
            std::string const text = field.Get<std::string>();
            if (text.empty())
                return def;
            return std::strtod(text.c_str(), nullptr);
        }

        double Round2(double v)
        {
            return std::round(v * 100.0) / 100.0;
        }

        enum class DbKind { World, Characters, Auth };

        QueryResult RunQuery(DbKind kind, std::string const& sql)
        {
            switch (kind)
            {
                case DbKind::Characters: return CharacterDatabase.Query(sql);
                case DbKind::Auth: return LoginDatabase.Query(sql);
                default: return WorldDatabase.Query(sql);
            }
        }

        // ---------------------------------------------------------------- 玩家相关

        Json BuildPlayerBrief(Player* player)
        {
            WorldSession* session = player->GetSession();
            Json p = Json::Object();
            p.Set("guid", player->GetGUID().ToString());
            p.Set("name", player->GetName());
            p.Set("accountId", static_cast<int64_t>(session ? session->GetAccountId() : 0));
            p.Set("level", static_cast<int64_t>(player->GetLevel()));
            p.Set("classId", static_cast<int64_t>(player->getClass()));
            p.Set("raceId", static_cast<int64_t>(player->getRace()));
            p.Set("mapId", static_cast<int64_t>(player->GetMapId()));
            p.Set("mapName", std::string(player->GetMap() ? player->GetMap()->GetMapName() : ""));
            p.Set("zoneId", static_cast<int64_t>(player->GetZoneId()));
            p.Set("areaId", static_cast<int64_t>(player->GetAreaId()));
            p.Set("x", Round2(player->GetPositionX()));
            p.Set("y", Round2(player->GetPositionY()));
            p.Set("z", Round2(player->GetPositionZ()));
            p.Set("orientation", Round2(player->GetOrientation()));
            p.Set("hp", static_cast<int64_t>(player->GetHealth()));
            p.Set("maxHp", static_cast<int64_t>(player->GetMaxHealth()));
            p.Set("moneyCopper", static_cast<int64_t>(player->GetMoney()));
            p.Set("phaseMask", static_cast<int64_t>(player->GetPhaseMask()));
            p.Set("gmLevel", static_cast<int64_t>(session ? static_cast<uint32>(session->GetSecurity()) : 0));
            return p;
        }

        Json BuildPlayerDetail(Player* player)
        {
            Json p = BuildPlayerBrief(player);
            WorldSession* session = player->GetSession();
            p.Set("latencyMs", static_cast<int64_t>(session ? session->GetLatency() : 0));
            p.Set("remoteAddress", std::string(session ? session->GetRemoteAddress() : ""));
            p.Set("inCombat", player->IsInCombat());
            p.Set("gameMaster", player->IsGameMaster());
            return p;
        }

        bool NameEquals(std::string const& a, std::string const& b)
        {
            return ToLower(a) == ToLower(b);
        }

        // ---------------------------------------------------------------- 只读工具

        Json ToolServerStatus(Json const& /*args*/)
        {
            Settings settings = GetSettings();

            //By leewheel 20261226 改用 shared_ptr 堆状态块，杜绝超时返回后栈引用悬垂
            //End By leewheel
            auto snapshot = std::make_shared<Json>(Json::Object());
            std::string error;
            bool ok = RunOnWorldThread([snapshot]()
            {
                snapshot->Set("onlinePlayers", static_cast<int64_t>(sWorldSessionMgr->GetPlayerCount()));
                snapshot->Set("activeSessions", static_cast<int64_t>(sWorldSessionMgr->GetActiveSessionCount()));
                snapshot->Set("queuedSessions", static_cast<int64_t>(sWorldSessionMgr->GetQueuedSessionCount()));
                snapshot->Set("maxOnlinePlayers", static_cast<int64_t>(sWorldSessionMgr->GetMaxPlayerCount()));
                snapshot->Set("playerLimit", static_cast<int64_t>(sWorldSessionMgr->GetPlayerAmountLimit()));
                snapshot->Set("worldStopping", World::IsStopped());
            }, 5000, error);
            if (!ok)
                throw ToolError("读取服务端状态失败：" + error);

            Json mcp = Json::Object();
            mcp.Set("port", static_cast<int64_t>(BoundPort()));
            mcp.Set("writeEnabled", settings.allowWrite);
            mcp.Set("sqlEnabled", settings.allowSql);
            mcp.Set("tokenRequired", !settings.token.empty());

            Json out = Json::Object();
            out.Set("name", McpServerName);
            out.Set("version", McpServerVersion);
            out.Set("uptimeSeconds", static_cast<int64_t>(UptimeSeconds()));
            out.Set("mcp", std::move(mcp));
            out.Set("world", *snapshot);
            return out;
        }

        Json ToolPlayersOnline(Json const& args)
        {
            uint64_t limit = ReadLimit(args, "limit", 50, 200);
            uint64_t offset = 0;
            TryGetUnsigned(args, "offset", offset);
            std::string filter = ToLower(Trim(args.GetString("name", "")));

            struct OnlinePlayersState { uint64_t total = 0; Json players = Json::Array(); };
            auto st = std::make_shared<OnlinePlayersState>();
            std::string error;
            bool ok = RunOnWorldThread([st, filter, offset, limit]()
            {
                std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                for (auto const& entry : ObjectAccessor::GetPlayers())
                {
                    Player* player = entry.second;
                    if (!player)
                        continue;
                    if (!filter.empty() && ToLower(player->GetName()).find(filter) == std::string::npos)
                        continue;
                    ++st->total;
                    if (st->total <= offset)
                        continue;
                    if (st->players.Size() >= limit)
                        continue;
                    st->players.Push(BuildPlayerBrief(player));
                }
            }, 5000, error);
            if (!ok)
                throw ToolError("读取在线玩家失败：" + error);

            Json out = Json::Object();
            out.Set("total", static_cast<int64_t>(st->total));
            out.Set("offset", static_cast<int64_t>(offset));
            out.Set("limit", static_cast<int64_t>(limit));
            out.Set("players", st->players);
            return out;
        }

        Json ToolPlayerDetail(Json const& args)
        {
            std::string name = Trim(args.GetString("name", ""));
            uint64_t guid = 0;
            bool hasGuid = TryGetUnsigned(args, "guid", guid);
            if (name.empty() && !hasGuid)
                throw ToolError("需要提供 name 或 guid 之一");

            auto found = std::make_shared<Json>();
            std::string error;
            bool ok = RunOnWorldThread([found, hasGuid, guid, name]()
            {
                std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                for (auto const& entry : ObjectAccessor::GetPlayers())
                {
                    Player* player = entry.second;
                    if (!player)
                        continue;
                    if (hasGuid && static_cast<uint64_t>(player->GetGUID().GetCounter()) != guid)
                        continue;
                    if (!name.empty() && !NameEquals(player->GetName(), name))
                        continue;
                    *found = BuildPlayerDetail(player);
                    break;
                }
            }, 5000, error);
            if (!ok)
                throw ToolError("读取玩家信息失败：" + error);
            if (found->IsNull())
                throw ToolError("该玩家当前不在线（本工具只查询在线角色）");
            return *found;
        }

        Json BuildSpawnRow(Field* f, bool isCreature)
        {
            Json s = Json::Object();
            s.Set("guid", FieldToInt(f[0]));
            s.Set("mapId", FieldToInt(f[1]));
            s.Set("phaseMask", FieldToInt(f[2]));
            s.Set("x", Round2(FieldToDouble(f[3])));
            s.Set("y", Round2(FieldToDouble(f[4])));
            s.Set("z", Round2(FieldToDouble(f[5])));
            s.Set("orientation", Round2(FieldToDouble(f[6])));
            s.Set("spawnTimeSecs", FieldToInt(f[7]));
            (void)isCreature;
            return s;
        }

        Json ToolCreatureLookup(Json const& args)
        {
            uint64_t entry = 0;
            bool hasEntry = TryGetUnsigned(args, "entry", entry);
            std::string name = Trim(args.GetString("name", ""));
            if (!hasEntry && name.empty())
                throw ToolError("需要提供 entry 或 name 之一");
            uint64_t spawnLimit = ReadLimit(args, "spawnLimit", 20, 100);

            std::string where;
            if (hasEntry)
                where = "`entry` = " + std::to_string(entry);
            else
                where = "`name` LIKE '%" + EscapeSql(name) + "%'";

            std::string sql = "SELECT `entry`, `name`, `subname`, `minlevel`, `maxlevel`, `rank`, `type`, `unit_class`, `faction`, `npcflag`, `AIName`, `ScriptName` "
                              "FROM `creature_template` WHERE " + where + " ORDER BY `entry` LIMIT 10";
            QueryResult result = WorldDatabase.Query(sql);

            Json matches = Json::Array();
            if (result)
            {
                do
                {
                    Field* f = result->Fetch();
                    int64_t entryId = FieldToInt(f[0]);
                    Json tpl = Json::Object();
                    tpl.Set("entry", entryId);
                    tpl.Set("name", FieldToTextOrNull(f[1]));
                    tpl.Set("subname", FieldToTextOrNull(f[2]));
                    tpl.Set("minLevel", FieldToInt(f[3]));
                    tpl.Set("maxLevel", FieldToInt(f[4]));
                    tpl.Set("rank", FieldToInt(f[5]));
                    tpl.Set("type", FieldToInt(f[6]));
                    tpl.Set("unitClass", FieldToInt(f[7]));
                    tpl.Set("faction", FieldToInt(f[8]));
                    tpl.Set("npcFlags", FieldToInt(f[9]));
                    tpl.Set("aiName", FieldToTextOrNull(f[10]));
                    tpl.Set("scriptName", FieldToTextOrNull(f[11]));

                    std::string idText = std::to_string(entryId);
                    int64_t spawnCount = 0;
                    if (QueryResult countRes = WorldDatabase.Query("SELECT COUNT(*) FROM `creature` WHERE `id` = " + idText))
                        spawnCount = FieldToInt(countRes->Fetch()[0]);
                    tpl.Set("spawnCount", spawnCount);

                    Json spawns = Json::Array();
                    if (spawnCount > 0)
                    {
                        std::string spawnSql = "SELECT `guid`, `map`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs` "
                                               "FROM `creature` WHERE `id` = " + idText + " ORDER BY `guid` LIMIT " + std::to_string(spawnLimit);
                        if (QueryResult spawnRes = WorldDatabase.Query(spawnSql))
                        {
                            do
                            {
                                spawns.Push(BuildSpawnRow(spawnRes->Fetch(), true));
                            } while (spawnRes->NextRow());
                        }
                    }
                    tpl.Set("spawns", std::move(spawns));
                    matches.Push(std::move(tpl));
                } while (result->NextRow());
            }

            Json out = Json::Object();
            out.Set("query", hasEntry ? "entry" : "name");
            out.Set("matches", std::move(matches));
            return out;
        }

        Json ToolGameObjectLookup(Json const& args)
        {
            uint64_t entry = 0;
            uint64_t guid = 0;
            bool hasEntry = TryGetUnsigned(args, "entry", entry);
            bool hasGuid = TryGetUnsigned(args, "guid", guid);
            if (!hasGuid)
                hasGuid = TryGetUnsigned(args, "spawnGuid", guid);
            std::string name = Trim(args.GetString("name", ""));
            if (!hasEntry && !hasGuid && name.empty())
                throw ToolError("需要提供 entry、spawnGuid（或 guid，指 gameobject.guid 数据库刷新行号）或 name 之一");
            uint64_t spawnLimit = ReadLimit(args, "spawnLimit", 20, 100);

            if (hasGuid)
            {
                std::string sql = "SELECT g.`guid`, g.`id`, g.`map`, g.`phaseMask`, g.`position_x`, g.`position_y`, g.`position_z`, g.`orientation`, g.`spawntimesecs`, "
                                  "t.`name`, t.`type`, t.`displayId`, t.`Data0`, t.`Data1`, t.`Data10`, t.`AIName`, t.`ScriptName` "
                                  "FROM `gameobject` g LEFT JOIN `gameobject_template` t ON t.`entry` = g.`id` WHERE g.`guid` = " + std::to_string(guid) + " LIMIT 1";
                QueryResult result = WorldDatabase.Query(sql);
                Json out = Json::Object();
                if (!result)
                {
                    out.Set("found", false);
                    return out;
                }
                Field* f = result->Fetch();
                out.Set("found", true);
                out.Set("spawnGuid", FieldToInt(f[0]));
                out.Set("entry", FieldToInt(f[1]));
                out.Set("mapId", FieldToInt(f[2]));
                out.Set("phaseMask", FieldToInt(f[3]));
                out.Set("x", Round2(FieldToDouble(f[4])));
                out.Set("y", Round2(FieldToDouble(f[5])));
                out.Set("z", Round2(FieldToDouble(f[6])));
                out.Set("orientation", Round2(FieldToDouble(f[7])));
                out.Set("spawnTimeSecs", FieldToInt(f[8]));
                out.Set("name", FieldToTextOrNull(f[9]));
                out.Set("type", FieldToInt(f[10]));
                out.Set("displayId", FieldToInt(f[11]));
                out.Set("data0", FieldToInt(f[12]));
                out.Set("data1", FieldToInt(f[13]));
                out.Set("data10", FieldToInt(f[14]));
                out.Set("aiName", FieldToTextOrNull(f[15]));
                out.Set("scriptName", FieldToTextOrNull(f[16]));
                return out;
            }

            //By leewheel 20261226 支持中文名查询 gameobject_template_locale.name（zhCN）
            //End By leewheel
            std::string where;
            if (hasEntry)
                where = "`entry` = " + std::to_string(entry);
            else
            {
                std::string const esc = EscapeSql(name);
                where = "(`name` LIKE '%" + esc + "%' OR `entry` IN (SELECT `entry` FROM `gameobject_template_locale` WHERE `locale` = 'zhCN' AND `name` LIKE '%" + esc + "%'))";
            }

            std::string sql = "SELECT `entry`, `type`, `name`, `displayId`, `size`, `Data0`, `Data1`, `Data10`, `AIName`, `ScriptName` "
                              "FROM `gameobject_template` WHERE " + where + " ORDER BY `entry` LIMIT 10";
            QueryResult result = WorldDatabase.Query(sql);

            Json matches = Json::Array();
            if (result)
            {
                do
                {
                    Field* f = result->Fetch();
                    int64_t entryId = FieldToInt(f[0]);
                    Json tpl = Json::Object();
                    tpl.Set("entry", entryId);
                    tpl.Set("type", FieldToInt(f[1]));
                    tpl.Set("name", FieldToTextOrNull(f[2]));
                    tpl.Set("displayId", FieldToInt(f[3]));
                    tpl.Set("size", FieldToDouble(f[4]));
                    tpl.Set("data0", FieldToInt(f[5]));
                    tpl.Set("data1", FieldToInt(f[6]));
                    tpl.Set("data10", FieldToInt(f[7]));
                    tpl.Set("aiName", FieldToTextOrNull(f[8]));
                    tpl.Set("scriptName", FieldToTextOrNull(f[9]));
                    bool const isChest = FieldToInt(f[1]) == 3;
                    tpl.Set("lootId", static_cast<int64_t>(isChest ? FieldToInt(f[6]) : 0));
                    tpl.Set("isWorldforgedPickup", FieldToText(f[9]) == "worldforged_pickup");

                    std::string idText = std::to_string(entryId);
                    int64_t spawnCount = 0;
                    if (QueryResult countRes = WorldDatabase.Query("SELECT COUNT(*) FROM `gameobject` WHERE `id` = " + idText))
                        spawnCount = FieldToInt(countRes->Fetch()[0]);
                    tpl.Set("spawnCount", spawnCount);

                    Json spawns = Json::Array();
                    if (spawnCount > 0)
                    {
                        std::string spawnSql = "SELECT `guid`, `map`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs` "
                                               "FROM `gameobject` WHERE `id` = " + idText + " ORDER BY `guid` LIMIT " + std::to_string(spawnLimit);
                        if (QueryResult spawnRes = WorldDatabase.Query(spawnSql))
                        {
                            do
                            {
                                spawns.Push(BuildSpawnRow(spawnRes->Fetch(), false));
                            } while (spawnRes->NextRow());
                        }
                    }
                    tpl.Set("spawns", std::move(spawns));
                    matches.Push(std::move(tpl));
                } while (result->NextRow());
            }

            //By leewheel 20261226 给匹配结果补 zhCN 中文名
            //End By leewheel
            std::string entryIds;
            for (Json const& m : matches.Items())
                entryIds += (entryIds.empty() ? "" : ",") + std::to_string(m.GetInt("entry", 0));
            Json withZh = Json::Array();
            if (!entryIds.empty())
            {
                std::vector<std::pair<int64_t, std::string>> zhNames;
                if (QueryResult zr = WorldDatabase.Query(
                        "SELECT `entry`, `name` FROM `gameobject_template_locale` WHERE `locale` = 'zhCN' AND `entry` IN (" + entryIds + ")"))
                    do
                    {
                        Field* zf = zr->Fetch();
                        zhNames.emplace_back(FieldToInt(zf[0]), FieldToText(zf[1]));
                    } while (zr->NextRow());
                for (Json const& m : matches.Items())
                {
                    Json copy = m;
                    int64_t const eid = m.GetInt("entry", 0);
                    std::string zh;
                    for (auto const& kv : zhNames)
                        if (kv.first == eid)
                        {
                            zh = kv.second;
                            break;
                        }
                    copy.Set("nameZh", zh);
                    withZh.Push(std::move(copy));
                }
            }
            else
                withZh = matches;

            Json out = Json::Object();
            out.Set("matches", std::move(withZh));
            out.Set("guidFieldNote", "guid 与 spawnGuid 参数均指 gameobject.guid（数据库刷新点稳定 ID），不是运行时局部对象 GUID");
            return out;
        }

        Json ToolQuestLookup(Json const& args)
        {
            uint64_t id = 0;
            bool hasId = TryGetUnsigned(args, "id", id);
            std::string title = Trim(args.GetString("title", ""));
            if (!hasId && title.empty())
                throw ToolError("需要提供 id 或 title 之一");

            //By leewheel 20261226 支持中文标题查询 quest_template_locale.Title（zhCN）
            //End By leewheel
            std::string where;
            if (hasId)
                where = "`ID` = " + std::to_string(id);
            else
            {
                std::string const esc = EscapeSql(title);
                where = "(`LogTitle` LIKE '%" + esc + "%' OR `ID` IN (SELECT `ID` FROM `quest_template_locale` WHERE `locale` = 'zhCN' AND `Title` LIKE '%" + esc + "%'))";
            }

            std::string sql =
                "SELECT `ID`, `LogTitle`, `QuestLevel`, `MinLevel`, `QuestSortID`, `Flags`, `RewardMoney`, "
                "`RequiredNpcOrGo1`, `RequiredNpcOrGo2`, `RequiredNpcOrGo3`, `RequiredNpcOrGo4`, "
                "`RequiredNpcOrGoCount1`, `RequiredNpcOrGoCount2`, `RequiredNpcOrGoCount3`, `RequiredNpcOrGoCount4`, "
                "`RequiredItemId1`, `RequiredItemId2`, `RequiredItemId3`, `RequiredItemId4`, `RequiredItemId5`, `RequiredItemId6`, "
                "`RequiredItemCount1`, `RequiredItemCount2`, `RequiredItemCount3`, `RequiredItemCount4`, `RequiredItemCount5`, `RequiredItemCount6`, "
                "`RewardItem1`, `RewardAmount1`, `RewardItem2`, `RewardAmount2`, `RewardItem3`, `RewardAmount3`, `RewardItem4`, `RewardAmount4`, "
                "`RewardChoiceItemID1`, `RewardChoiceItemQuantity1`, `RewardChoiceItemID2`, `RewardChoiceItemQuantity2`, `RewardChoiceItemID3`, `RewardChoiceItemQuantity3`, "
                "`LogDescription`, `QuestDescription`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4` "
                "FROM `quest_template` WHERE " + where + " ORDER BY `ID` LIMIT 5";
            QueryResult result = WorldDatabase.Query(sql);

            Json matches = Json::Array();
            if (result)
            {
                do
                {
                    Field* f = result->Fetch();
                    int64_t questId = FieldToInt(f[0]);
                    Json q = Json::Object();
                    q.Set("id", questId);
                    q.Set("title", FieldToTextOrNull(f[1]));
                    q.Set("questLevel", FieldToInt(f[2]));
                    q.Set("minLevel", FieldToInt(f[3]));
                    q.Set("zoneOrSort", FieldToInt(f[4]));
                    q.Set("flags", FieldToInt(f[5]));
                    q.Set("rewardMoneyCopper", FieldToInt(f[6]));

                    Json objectives = Json::Array();
                    for (int i = 0; i < 4; ++i)
                    {
                        int64_t target = FieldToInt(f[7 + i]);
                        int64_t count = FieldToInt(f[11 + i]);
                        if (target != 0)
                        {
                            Json obj = Json::Object();
                            obj.Set("npcOrGo", target);
                            obj.Set("count", count);
                            objectives.Push(std::move(obj));
                        }
                    }
                    q.Set("objectives", std::move(objectives));

                    Json requiredItems = Json::Array();
                    for (int i = 0; i < 6; ++i)
                    {
                        int64_t item = FieldToInt(f[15 + i]);
                        int64_t count = FieldToInt(f[21 + i]);
                        if (item != 0)
                        {
                            Json obj = Json::Object();
                            obj.Set("item", item);
                            obj.Set("count", count);
                            requiredItems.Push(std::move(obj));
                        }
                    }
                    q.Set("requiredItems", std::move(requiredItems));

                    Json fixedRewards = Json::Array();
                    for (int i = 0; i < 4; ++i)
                    {
                        int64_t item = FieldToInt(f[27 + i * 2]);
                        int64_t amount = FieldToInt(f[28 + i * 2]);
                        if (item != 0)
                        {
                            Json obj = Json::Object();
                            obj.Set("item", item);
                            obj.Set("amount", amount);
                            fixedRewards.Push(std::move(obj));
                        }
                    }
                    q.Set("rewardItems", std::move(fixedRewards));

                    Json choiceRewards = Json::Array();
                    for (int i = 0; i < 3; ++i)
                    {
                        int64_t item = FieldToInt(f[35 + i * 2]);
                        int64_t amount = FieldToInt(f[36 + i * 2]);
                        if (item != 0)
                        {
                            Json obj = Json::Object();
                            obj.Set("item", item);
                            obj.Set("amount", amount);
                            choiceRewards.Push(std::move(obj));
                        }
                    }
                    q.Set("rewardChoiceItems", std::move(choiceRewards));

                    q.Set("logDescription", TruncateText(FieldToText(f[41]), 1500));
                    q.Set("questDescription", TruncateText(FieldToText(f[42]), 2000));
                    Json objectiveTexts = Json::Array();
                    for (int i = 0; i < 4; ++i)
                    {
                        std::string text = FieldToText(f[43 + i]);
                        if (!text.empty())
                            objectiveTexts.Push(TruncateText(text, 400));
                    }
                    q.Set("objectiveTexts", std::move(objectiveTexts));

                    if (QueryResult addon = WorldDatabase.Query(
                        "SELECT `SpecialFlags`, `AllowableClasses`, `MaxLevel`, `PrevQuestID`, `NextQuestID`, `ExclusiveGroup` "
                        "FROM `quest_template_addon` WHERE `ID` = " + std::to_string(questId)))
                    {
                        Field* af = addon->Fetch();
                        Json a = Json::Object();
                        a.Set("specialFlags", FieldToInt(af[0]));
                        a.Set("allowableClasses", FieldToInt(af[1]));
                        a.Set("maxLevel", FieldToInt(af[2]));
                        a.Set("prevQuestId", FieldToInt(af[3]));
                        a.Set("nextQuestId", FieldToInt(af[4]));
                        a.Set("exclusiveGroup", FieldToInt(af[5]));
                        q.Set("addon", std::move(a));
                    }
                    matches.Push(std::move(q));
                } while (result->NextRow());
            }

            //By leewheel 20261226 为每个匹配任务补 titleZh 中文字段
            //End By leewheel
            std::string idsList;
            for (Json const& m : matches.Items())
                idsList += (idsList.empty() ? "" : ",") + std::to_string(m.GetInt("id", 0));
            std::vector<std::pair<int64_t, std::string>> zhTitles;
            if (!idsList.empty())
                if (QueryResult zr = WorldDatabase.Query("SELECT `ID`, `Title` FROM `quest_template_locale` WHERE `locale` = 'zhCN' AND `ID` IN (" + idsList + ")"))
                    do
                    {
                        Field* zf = zr->Fetch();
                        zhTitles.emplace_back(FieldToInt(zf[0]), FieldToText(zf[1]));
                    } while (zr->NextRow());
            Json finalMatches = Json::Array();
            for (Json const& m : matches.Items())
            {
                Json copy = m;
                int64_t const qid = m.GetInt("id", 0);
                std::string zh;
                for (auto const& kv : zhTitles)
                    if (kv.first == qid)
                    {
                        zh = kv.second;
                        break;
                    }
                copy.Set("titleZh", zh.empty() ? m.GetString("title", "") : zh);
                finalMatches.Push(std::move(copy));
            }

            Json out = Json::Object();
            out.Set("matches", std::move(finalMatches));
            return out;
        }

        Json ToolItemLookup(Json const& args)
        {
            uint64_t entry = 0;
            bool hasEntry = TryGetUnsigned(args, "entry", entry);
            std::string name = Trim(args.GetString("name", ""));
            if (!hasEntry && name.empty())
                throw ToolError("需要提供 entry 或 name 之一");

            std::string where;
            if (hasEntry)
                where = "`entry` = " + std::to_string(entry);
            else
                where = "`name` LIKE '%" + EscapeSql(name) + "%'";

            std::string sql =
                "SELECT `entry`, `name`, `class`, `subclass`, `Quality`, `ItemLevel`, `RequiredLevel`, `InventoryType`, "
                "`BuyPrice`, `SellPrice`, `bonding`, `displayid`, `Flags`, `spellid_1`, `spellid_2`, `spellid_3`, `description` "
                "FROM `item_template` WHERE " + where + " ORDER BY `entry` LIMIT 15";
            QueryResult result = WorldDatabase.Query(sql);

            Json matches = Json::Array();
            if (result)
            {
                do
                {
                    Field* f = result->Fetch();
                    Json item = Json::Object();
                    item.Set("entry", FieldToInt(f[0]));
                    item.Set("name", FieldToTextOrNull(f[1]));
                    item.Set("class", FieldToInt(f[2]));
                    item.Set("subclass", FieldToInt(f[3]));
                    item.Set("quality", FieldToInt(f[4]));
                    item.Set("itemLevel", FieldToInt(f[5]));
                    item.Set("requiredLevel", FieldToInt(f[6]));
                    item.Set("inventoryType", FieldToInt(f[7]));
                    item.Set("buyPriceCopper", FieldToInt(f[8]));
                    item.Set("sellPriceCopper", FieldToInt(f[9]));
                    item.Set("binding", FieldToInt(f[10]));
                    item.Set("displayId", FieldToInt(f[11]));
                    item.Set("flags", FieldToInt(f[12]));
                    item.Set("spellId1", FieldToInt(f[13]));
                    item.Set("spellId2", FieldToInt(f[14]));
                    item.Set("spellId3", FieldToInt(f[15]));
                    item.Set("description", TruncateText(FieldToText(f[16]), 800));
                    matches.Push(std::move(item));
                } while (result->NextRow());
            }

            Json out = Json::Object();
            out.Set("matches", std::move(matches));
            return out;
        }

        // 去掉字符串字面量与 SQL 注释（-- 、# 行注释与 /* */ 块注释），防分号/关键字藏在注释或字符串里绕过检查
        std::string StripSqlStringLiterals(std::string const& sql)
        {
            std::string out;
            out.reserve(sql.size());
            bool inSingle = false;
            bool inDouble = false;
            for (size_t i = 0; i < sql.size(); ++i)
            {
                char c = sql[i];
                if (inSingle || inDouble)
                {
                    char quote = inSingle ? '\'' : '"';
                    if (c == '\\' && i + 1 < sql.size())
                    {
                        ++i;
                        continue;
                    }
                    if (c == quote)
                    {
                        if (i + 1 < sql.size() && sql[i + 1] == quote)
                        {
                            ++i;
                            continue;
                        }
                        inSingle = false;
                        inDouble = false;
                    }
                    continue;
                }
                if (c == '\'')
                {
                    inSingle = true;
                    continue;
                }
                if (c == '"')
                {
                    inDouble = true;
                    continue;
                }
                //By leewheel 20261226 SQL 注释剥离，防注释里藏分号或注释掉安全校验
                //End By leewheel
                if (c == '#' || (c == '-' && i + 1 < sql.size() && sql[i + 1] == '-'))
                {
                    while (i < sql.size() && sql[i] != '\n')
                        ++i;
                    out.push_back(' ');
                    continue;
                }
                if (c == '/' && i + 1 < sql.size() && sql[i + 1] == '*')
                {
                    i += 2;
                    while (i + 1 < sql.size() && !(sql[i] == '*' && sql[i + 1] == '/'))
                        ++i;
                    if (i + 1 < sql.size())
                        ++i; // 指到闭合 '/' 的下标前一位，循环 ++i 后跳过 '/'
                    out.push_back(' ');
                    continue;
                }
                out.push_back(c);
            }
            return out;
        }

        bool IsForbiddenSqlWord(std::string const& word)
        {
            static std::vector<std::string> const forbidden = {
                "insert", "update", "delete", "drop", "alter", "create", "truncate", "replace",
                "rename", "grant", "revoke", "lock", "unlock", "call", "load", "outfile", "dumpfile",
                "prepare", "execute", "deallocate", "kill", "flush", "purge", "commit", "rollback",
                "savepoint", "begin", "set", "into", "handler", "do", "signal", "resignal",
                "transaction", "temporary", "start", "restart", "shutdown", "optimize", "repair",
                "analyze", "check", "checksum", "install", "uninstall", "reset"
            };
            return std::find(forbidden.begin(), forbidden.end(), word) != forbidden.end();
        }

        bool HasForbiddenSqlWord(std::string const& lowerSql)
        {
            std::string word;
            for (char c : lowerSql)
            {
                if ((c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_')
                    word.push_back(c);
                else
                {
                    if (IsForbiddenSqlWord(word))
                        return true;
                    word.clear();
                }
            }
            return IsForbiddenSqlWord(word);
        }

        Json ToolSqlQuery(Json const& args)
        {
            Settings settings = GetSettings();
            if (!settings.allowSql)
                throw ToolError("SQL 查询未开启：请在配置中设置 WorldMcp.AllowSql = 1 后重启服务端或执行 reload config");

            std::string dbName = ToLower(Trim(args.GetString("db", "world")));
            DbKind kind;
            if (dbName == "world" || dbName == "acore_world")
                kind = DbKind::World;
            else if (dbName == "characters" || dbName == "acore_characters")
                kind = DbKind::Characters;
            else if (dbName == "auth" || dbName == "acore_auth")
                kind = DbKind::Auth;
            else
                throw ToolError("不支持的 db 参数：" + dbName + "（可选 world / characters / auth）");

            std::string sql = Trim(args.GetString("sql", ""));
            if (sql.empty())
                throw ToolError("sql 不能为空");
            if (sql.size() > 20000)
                throw ToolError("SQL 过长（上限 20000 字节）");
            // 去掉末尾分号
            while (!sql.empty() && (sql.back() == ';' || std::isspace(static_cast<unsigned char>(sql.back()))))
                sql.pop_back();

            std::string code = StripSqlStringLiterals(sql);
            if (code.find(';') != std::string::npos)
                throw ToolError("只允许单条只读语句（检测到多条语句）");
            if (code.find('\\') != std::string::npos)
                throw ToolError("SQL 中不允许在字符串外使用反斜杠");

            std::string lower = ToLower(sql);
            std::string firstWord;
            for (char c : lower)
            {
                if ((c >= 'a' && c <= 'z') || c == '_')
                    firstWord.push_back(c);
                else if (!firstWord.empty())
                    break;
            }
            static std::vector<std::string> const allowedFirst = { "select", "show", "describe", "desc", "explain", "with" };
            if (std::find(allowedFirst.begin(), allowedFirst.end(), firstWord) == allowedFirst.end())
                throw ToolError("只允许只读查询（SELECT / SHOW / DESCRIBE / EXPLAIN / WITH）");

            if (HasForbiddenSqlWord(lower))
                throw ToolError("SQL 包含被禁止的写入/管理关键字，sql_query 只允许只读查询");

            uint64_t maxAllowed = std::min<uint64_t>(settings.maxSqlRows, 200);
            uint64_t limit = ReadLimit(args, "limit", 50, maxAllowed);

            //By leewheel 20261226 外层 SQL 未显式带 LIMIT 时自动追加行数上限，防止一次把百万行拉进内存
            //End By leewheel
            if (firstWord == "select" && lower.find("limit") == std::string::npos)
                sql += " LIMIT " + std::to_string(std::max<uint64_t>(limit, 100));

            QueryResult result = RunQuery(kind, sql);
            Json columns = Json::Array();
            Json rows = Json::Array();
            int64_t totalRows = 0;
            bool truncated = false;
            if (result)
            {
                uint32_t fieldCount = result->GetFieldCount();
                for (uint32_t i = 0; i < fieldCount; ++i)
                    columns.Push(result->GetFieldName(i));
                totalRows = static_cast<int64_t>(result->GetRowCount());
                do
                {
                    if (rows.Size() >= limit)
                    {
                        truncated = true;
                        break;
                    }
                    Field* fields = result->Fetch();
                    Json row = Json::Array();
                    for (uint32_t i = 0; i < fieldCount; ++i)
                        row.Push(fields[i].IsNull() ? Json() : Json(fields[i].Get<std::string>()));
                    rows.Push(std::move(row));
                } while (result->NextRow());
            }

            Json out = Json::Object();
            out.Set("db", dbName);
            out.Set("columns", std::move(columns));
            out.Set("rowCount", static_cast<int64_t>(rows.Size()));
            out.Set("rows", std::move(rows));
            out.Set("totalRows", totalRows);
            out.Set("truncated", truncated);
            return out;
        }

        Json ToolLogTail(Json const& args)
        {
            Settings settings = GetSettings();
            static std::vector<std::string> const allowedFiles = {
                "Server.log", "Errors.log", "DBErrors.log", "Playerbots.log",
                "CoaBots.log", "Chat.log", "Auth.log", "BotLoot.log"
            };
            std::string file = Trim(args.GetString("file", "Server.log"));
            if (std::find(allowedFiles.begin(), allowedFiles.end(), file) == allowedFiles.end())
                throw ToolError("只允许读取服务端日志文件：" + JoinStrings(allowedFiles, "、"));

            uint64_t lines = ReadLimit(args, "lines", 60, std::min<uint64_t>(settings.maxLogLines, 400));
            std::string filter = args.GetString("filter", "");

            std::string path = LogsDir();
            if (!path.empty() && path.back() != '/' && path.back() != '\\')
                path.push_back('/');
            path += file;

            std::ifstream in(path, std::ios::binary | std::ios::ate);
            if (!in)
                throw ToolError("日志文件不存在或无法打开：" + path);
            std::streamoff size = in.tellg();
            if (size < 0)
                size = 0;
            constexpr size_t MaxTailBytes = 512 * 1024;
            size_t startOffset = 0;
            if (static_cast<uint64_t>(size) > MaxTailBytes)
                startOffset = static_cast<size_t>(size) - MaxTailBytes;
            in.seekg(static_cast<std::streamoff>(startOffset), std::ios::beg);
            std::string chunk(static_cast<size_t>(size) - startOffset, '\0');
            in.read(chunk.data(), static_cast<std::streamsize>(chunk.size()));
            chunk.resize(static_cast<size_t>(in.gcount()));
            if (startOffset > 0)
            {
                size_t nl = chunk.find('\n');
                if (nl != std::string::npos)
                    chunk.erase(0, nl + 1);
            }

            std::vector<std::string> matched;
            size_t pos = 0;
            while (pos <= chunk.size())
            {
                size_t nl = chunk.find('\n', pos);
                std::string line = chunk.substr(pos, nl == std::string::npos ? std::string::npos : nl - pos);
                if (!line.empty() && line.back() == '\r')
                    line.pop_back();
                if (filter.empty() || line.find(filter) != std::string::npos)
                    matched.push_back(std::move(line));
                if (nl == std::string::npos)
                    break;
                pos = nl + 1;
            }

            Json outLines = Json::Array();
            size_t begin = matched.size() > lines ? matched.size() - static_cast<size_t>(lines) : 0;
            for (size_t i = begin; i < matched.size(); ++i)
                outLines.Push(matched[i]);

            Json out = Json::Object();
            out.Set("file", file);
            out.Set("path", path);
            out.Set("sizeBytes", static_cast<int64_t>(size));
            out.Set("matchedLines", static_cast<int64_t>(matched.size()));
            out.Set("lines", std::move(outLines));
            return out;
        }

        // ---------------------------------------------------------------- 写工具

        void RequireWrite()
        {
            Settings settings = GetSettings();
            if (!settings.allowWrite)
                throw ToolError("写操作未开启：请在 configs/modules/mod-worldserver-mcp.conf 中设置 WorldMcp.AllowWrite = 1，重启服务端或执行 reload config 后再试");
        }

        Json ToolBroadcast(Json const& args)
        {
            RequireWrite();
            std::string message = Trim(args.GetString("message", ""));
            if (message.empty())
                throw ToolError("message 不能为空");
            if (message.size() > 2000)
                throw ToolError("公告内容过长（上限 2000 字节）");

            auto msgCopy = std::make_shared<std::string>(message);
            std::string error;
            bool ok = RunOnWorldThread([msgCopy]()
            {
                sWorldSessionMgr->SendServerMessage(SERVER_MSG_STRING, *msgCopy);
            }, 5000, error);
            if (!ok)
                throw ToolError("发送全服公告失败：" + error);

            Json out = Json::Object();
            out.Set("sent", true);
            out.Set("message", message);
            return out;
        }

        bool IsAllowedConsoleCommand(std::string const& raw, std::string& normalized, std::string& reason)
        {
            normalized = Trim(raw);
            if (normalized.empty())
            {
                reason = "命令不能为空";
                return false;
            }
            if (normalized.size() > 1000)
            {
                reason = "命令过长（上限 1000 字节）";
                return false;
            }
            for (char c : normalized)
            {
                if (c == '\n' || c == '\r' || c == '\0')
                {
                    reason = "命令不能包含换行或控制字符";
                    return false;
                }
            }

            std::string lower = ToLower(normalized);
            if (lower == "server info" || lower == "saveall" || lower == "reload config")
                return true;
            if (StartsWith(lower, "announce ") && normalized.size() > 9)
                return true;
            if (StartsWith(lower, "kick ") && normalized.size() > 5 && normalized.size() <= 70)
                return true;

            reason = "命令不在白名单内；允许的命令：server info、saveall、reload config、announce <文本>、kick <角色名>";
            return false;
        }

        Json ToolConsoleCommand(Json const& args)
        {
            RequireWrite();
            std::string command;
            std::string why;
            if (!IsAllowedConsoleCommand(args.GetString("command", ""), command, why))
                throw ToolError(why);

            CliResult result;
            std::string error;
            if (!RunCliCommand(command, result, error))
                throw ToolError("执行控制台命令失败：" + error);

            Json out = Json::Object();
            out.Set("command", command);
            out.Set("success", result.success);
            out.Set("output", TruncateText(result.output, 8000));
            return out;
        }

        // ---------------------------------------------------------------- agent 接管机器人聊天 / 个性

        // agent 心跳：只有 agent 在轮询/连接时 worldserver 才接管机器人聊天，否则机器人照常用本地台词
        void TouchAgentActivity()
        {
            std::string dir = sConfigMgr->GetOption<std::string>("LogsDir", "logs");
            if (dir.empty())
                dir = "logs";
            std::ofstream out(dir + "/world-mcp-agent.json", std::ios::binary | std::ios::trunc);
            if (out)
                out << std::chrono::duration_cast<std::chrono::seconds>(
                    std::chrono::system_clock::now().time_since_epoch()).count() << "\n";
        }

        std::string OnlineBotName(uint32 guid)
        {
            auto name = std::make_shared<std::string>();
            std::string error;
            bool ok = RunOnWorldThread([name, guid]()
            {
                std::shared_lock<std::shared_mutex> lock(*HashMapHolder<Player>::GetLock());
                for (auto const& entry : ObjectAccessor::GetPlayers())
                {
                    Player* p = entry.second;
                    if (p && p->GetGUID().GetCounter() == guid)
                    {
                        *name = p->GetName();
                        break;
                    }
                }
            }, 3000, error);
            (void)ok;
            return *name;
        }

        Json ToolBotPersonaPending(Json const& args)
        {
            uint64_t limit = ReadLimit(args, "limit", 50, 200);
            QueryResult r = PlayerbotsDatabase.Query(
                "SELECT s.`bot_guid`, s.`archetype`, s.`pace`, s.`sociability`, s.`curiosity`, s.`greed`, "
                "s.`aggression`, s.`source`, s.`persona` FROM `playerbots_coa_soul` s "
                "WHERE s.`persona` = '' OR s.`persona` IS NULL OR s.`source` = 0 "
                "ORDER BY s.`bot_guid` LIMIT " + std::to_string(limit));
            Json bots = Json::Array();
            if (r)
            {
                do
                {
                    Field* f = r->Fetch();
                    uint32 guid = static_cast<uint32>(FieldToInt(f[0]));
                    std::string name = OnlineBotName(guid);
                    if (name.empty())
                        continue; // 只列在线机器人
                    Json b = Json::Object();
                    b.Set("guid", static_cast<int64_t>(guid));
                    b.Set("name", name);
                    b.Set("archetype", FieldToInt(f[1]));
                    b.Set("pace", FieldToInt(f[2]));
                    b.Set("sociability", FieldToInt(f[3]));
                    b.Set("curiosity", FieldToInt(f[4]));
                    b.Set("greed", FieldToInt(f[5]));
                    b.Set("aggression", FieldToInt(f[6]));
                    b.Set("source", FieldToInt(f[7]));
                    bots.Push(std::move(b));
                } while (r->NextRow());
            }
            Json out = Json::Object();
            out.Set("bots", std::move(bots));
            return out;
        }

        Json ToolBotPersonaSet(Json const& args)
        {
            uint64_t guid = 0;
            if (!TryGetUnsigned(args, "guid", guid) || guid == 0 || guid > 0xFFFFFFFFULL)
                throw ToolError("需要提供有效的机器人 guid（bot_guid）");
            std::string persona = Trim(args.GetString("persona", ""));
            if (persona.empty())
                throw ToolError("persona 不能为空");
            if (persona.size() > 240)
                throw ToolError("persona 过长（上限 240 字节）");
            for (char c : persona)
                if (c == '\n' || c == '\r' || c == '\0')
                    throw ToolError("persona 不能包含换行或控制字符");
            bool playerOverride = args.GetBool("player_override", false);

            std::string idText = std::to_string(guid);
            std::string existing;
            int64_t source = 0;
            if (QueryResult cur = PlayerbotsDatabase.Query(
                    "SELECT `persona`, `source` FROM `playerbots_coa_soul` WHERE `bot_guid` = " + idText))
            {
                existing = FieldToText(cur->Fetch()[0]);
                source = FieldToInt(cur->Fetch()[1]);
            }
            if (!existing.empty() && !playerOverride)
            {
                Json out = Json::Object();
                out.Set("updated", false);
                out.Set("alreadySet", true);
                out.Set("guid", static_cast<int64_t>(guid));
                out.Set("persona", existing);
                out.Set("source", source);
                out.Set("message", "该机器人已有个性的，不再覆盖；只有玩家自己修改（player_override=true）才能改");
                return out;
            }

            // 行不存在时先建行（默认空个性），再原子更新；非玩家修改时严格限定只写空个性
            PlayerbotsDatabase.Execute(
                "INSERT IGNORE INTO `playerbots_coa_soul` (`bot_guid`, `archetype`, `pace`, `sociability`, "
                "`curiosity`, `greed`, `aggression`, `seed`, `source`, `version`, `persona`, `created_at`, `updated_at`) "
                "VALUES (" + idText + ", 1, 50, 50, 50, 50, 50, " + std::to_string(guid) +
                ", 0, 1, '', UNIX_TIMESTAMP(), UNIX_TIMESTAMP())");
            PlayerbotsDatabase.Execute(
                "UPDATE `playerbots_coa_soul` SET `persona` = '" + EscapeSql(persona) + "', `source` = " +
                (playerOverride ? "2" : "1") + ", `updated_at` = UNIX_TIMESTAMP() WHERE `bot_guid` = " + idText +
                (playerOverride ? std::string() : " AND (`persona` = '' OR `persona` IS NULL) AND `source` = 0"));

            Json out = Json::Object();
            out.Set("updated", true);
            out.Set("alreadySet", false);
            out.Set("guid", static_cast<int64_t>(guid));
            out.Set("persona", persona);
            out.Set("source", playerOverride ? 2 : 1);
            out.Set("playerOverride", playerOverride);
            return out;
        }

        Json ToolBotPersonaGet(Json const& args)
        {
            uint64_t guid = 0;
            if (!TryGetUnsigned(args, "guid", guid) || guid == 0)
                throw ToolError("需要提供有效的机器人 guid");
            std::string idText = std::to_string(guid);
            Json out = Json::Object();
            out.Set("guid", static_cast<int64_t>(guid));
            out.Set("name", OnlineBotName(static_cast<uint32>(guid)));
            if (QueryResult r = PlayerbotsDatabase.Query(
                    "SELECT `persona`, `source`, `archetype`, `updated_at` FROM `playerbots_coa_soul` WHERE `bot_guid` = " + idText))
            {
                Field* f = r->Fetch();
                out.Set("found", true);
                out.Set("persona", FieldToText(f[0]));
                out.Set("source", FieldToInt(f[1]));
                out.Set("archetype", FieldToInt(f[2]));
                out.Set("updatedAt", FieldToInt(f[3]));
            }
            else
            {
                out.Set("found", false);
            }
            return out;
        }

        Json ToolBotPersonaList(Json const& args)
        {
            uint64_t limit = ReadLimit(args, "limit", 50, 200);
            QueryResult r = PlayerbotsDatabase.Query(
                "SELECT `bot_guid`, `persona`, `source`, `updated_at` FROM `playerbots_coa_soul` "
                "WHERE `persona` <> '' ORDER BY `updated_at` DESC, `bot_guid` LIMIT " + std::to_string(limit));
            Json bots = Json::Array();
            if (r)
            {
                do
                {
                    Field* f = r->Fetch();
                    Json b = Json::Object();
                    b.Set("guid", FieldToInt(f[0]));
                    b.Set("name", OnlineBotName(static_cast<uint32>(FieldToInt(f[0]))));
                    b.Set("persona", FieldToText(f[1]));
                    b.Set("source", FieldToInt(f[2]));
                    b.Set("updatedAt", FieldToInt(f[3]));
                    bots.Push(std::move(b));
                } while (r->NextRow());
            }
            Json out = Json::Object();
            out.Set("bots", std::move(bots));
            return out;
        }

        Json ToolBotChatPending(Json const& args)
        {
            TouchAgentActivity();
            uint64_t limit = ReadLimit(args, "limit", 20, 100);
            bool claim = args.GetBool("claim", true);
            QueryResult r = PlayerbotsDatabase.Query(
                "SELECT `id`, `bot_guid`, `bot_name`, `channel`, `target_name`, `map_id`, `zone_id`, "
                "`fallback_text`, `persona`, `context`, `state`, `created_at`, `topic_id`, `topic_text`, "
                "`recent_lines`, `due_at` FROM `playerbots_coa_chat_takeover` "
                "WHERE `state` IN ('pending','claimed') ORDER BY `id` ASC LIMIT " + std::to_string(limit));
            Json requests = Json::Array();
            std::vector<uint64_t> claimIds;
            if (r)
            {
                do
                {
                    Field* f = r->Fetch();
                    Json q = Json::Object();
                    q.Set("id", FieldToInt(f[0]));
                    q.Set("botGuid", FieldToInt(f[1]));
                    q.Set("botName", FieldToText(f[2]));
                    q.Set("channel", FieldToInt(f[3]));
                    q.Set("targetName", FieldToText(f[4]));
                    q.Set("mapId", FieldToInt(f[5]));
                    q.Set("zoneId", FieldToInt(f[6]));
                    q.Set("fallbackText", FieldToText(f[7]));
                    q.Set("persona", FieldToText(f[8]));
                    q.Set("context", FieldToText(f[9]));
                    q.Set("state", FieldToText(f[10]));
                    q.Set("createdAt", FieldToInt(f[11]));
                    q.Set("topicId", FieldToInt(f[12]));
                    q.Set("topicText", FieldToText(f[13]));
                    q.Set("recentLines", FieldToText(f[14]));
                    q.Set("dueAt", FieldToInt(f[15]));
                    if (claim && FieldToText(f[10]) == "pending")
                        claimIds.push_back(static_cast<uint64_t>(FieldToInt(f[0])));
                    requests.Push(std::move(q));
                } while (r->NextRow());
            }
            if (claim && !claimIds.empty())
            {
                std::string ids;
                for (uint64_t id : claimIds)
                    ids += (ids.empty() ? "" : ",") + std::to_string(id);
                PlayerbotsDatabase.Execute(
                    "UPDATE `playerbots_coa_chat_takeover` SET `state` = 'claimed', `claimed_at` = UNIX_TIMESTAMP() "
                    "WHERE `id` IN (" + ids + ") AND `state` = 'pending'");
            }
            Json out = Json::Object();
            out.Set("requests", std::move(requests));
            return out;
        }

        Json ToolBotChatReply(Json const& args)
        {
            TouchAgentActivity();
            uint64_t id = 0;
            if (!TryGetUnsigned(args, "id", id) || id == 0)
                throw ToolError("需要提供有效的请求 id");
            std::string text = Trim(args.GetString("text", "")); // 空字符串代表本次保持沉默
            if (!text.empty())
            {
                if (text.size() > 120)
                    throw ToolError("回复过长（上限 120 字节，最多 30 字）");
                size_t chars = 0;
                for (unsigned char c : text)
                {
                    if (c < 0x20 || c == '<' || c == '>' || c == '|')
                        throw ToolError("回复包含非法字符或换行");
                    if ((c & 0xC0) != 0x80)
                        ++chars;
                }
                if (chars > 30)
                    throw ToolError("回复过长（最多 30 字，游戏聊天不宜刷长句）");
                std::string lower = ToLower(text);
                if (lower.find("http://") != std::string::npos ||
                    lower.find("https://") != std::string::npos ||
                    lower.find("www.") != std::string::npos)
                    throw ToolError("回复不能包含链接");
            }
            std::string idText = std::to_string(id);
            QueryResult check = PlayerbotsDatabase.Query(
                "SELECT `state` FROM `playerbots_coa_chat_takeover` WHERE `id` = " + idText);
            if (!check)
                throw ToolError("找不到该请求 id：" + idText);
            std::string const state = FieldToText(check->Fetch()[0]);
            if (state != "pending" && state != "claimed")
                throw ToolError("该请求已处理（当前 state=" + state + "），不能重复回复");

            PlayerbotsDatabase.Execute(
                "UPDATE `playerbots_coa_chat_takeover` SET `state` = 'replied', `reply_text` = '" +
                EscapeSql(text) + "', `replied_at` = UNIX_TIMESTAMP() WHERE `id` = " + idText +
                " AND `state` IN ('pending','claimed')");
            Json out = Json::Object();
            out.Set("id", static_cast<int64_t>(id));
            out.Set("accepted", true);
            out.Set("silent", text.empty());
            out.Set("text", text);
            return out;
        }

        Json ToolBotChatStats(Json const& /*args*/)
        {
            Json states = Json::Object();
            if (QueryResult r = PlayerbotsDatabase.Query(
                    "SELECT `state`, COUNT(*) FROM `playerbots_coa_chat_takeover` GROUP BY `state`"))
                do
                {
                    Field* f = r->Fetch();
                    states.Set(FieldToText(f[0]), FieldToInt(f[1]));
                } while (r->NextRow());
            Json sources = Json::Object();
            if (QueryResult r = PlayerbotsDatabase.Query(
                    "SELECT `source`, COUNT(*) FROM `playerbots_coa_soul` WHERE `persona` <> '' GROUP BY `source`"))
                do
                {
                    Field* f = r->Fetch();
                    sources.Set(std::to_string(FieldToInt(f[0])), FieldToInt(f[1]));
                } while (r->NextRow());
            Json out = Json::Object();
            out.Set("takeoverEnabled", sConfigMgr->GetOption<bool>("CoaLive.AgentTakeover.Enable", true));
            out.Set("queueStates", std::move(states));
            out.Set("personaSources", std::move(sources));
            return out;
        }

        // 发起多机器人话题讨论：由服务端排班，按 4~9 秒错峰逐位发言，每句不超过 30 字
        Json ToolBotTopicStart(Json const& args)
        {
            TouchAgentActivity();
            std::string topic = Trim(args.GetString("topic", ""));
            if (topic.empty())
                throw ToolError("需要提供讨论主题 topic");
            if (topic.size() > 240)
                throw ToolError("讨论主题过长（上限 240 字节）");
            for (char c : topic)
                if (c == '\n' || c == '\r' || c == '\0')
                    throw ToolError("讨论主题不能包含换行或控制字符");

            int64_t channel = args.GetInt("channel", 0);
            if (channel < 0 || channel > 45)
                throw ToolError("channel 超出范围（0~45）");
            int64_t maxTurns = args.GetInt("max_turns", 1);
            if (maxTurns < 1 || maxTurns > 5)
                throw ToolError("max_turns 超出范围（1~5）");

            Json const* botsArg = args.Find("bots");
            std::vector<uint32> bots;
            if (botsArg && !botsArg->IsArray())
                throw ToolError("bots 需要是机器人 guid 数组");
            if (botsArg && botsArg->IsArray())
            {
                for (Json const& item : botsArg->Items())
                {
                    uint32 guid = static_cast<uint32>(item.AsInt(0));
                    if (!guid || OnlineBotName(guid).empty())
                        continue;
                    if (QueryResult p = PlayerbotsDatabase.Query(
                            "SELECT `persona` FROM `playerbots_coa_soul` WHERE `bot_guid` = " + std::to_string(guid)))
                        if (FieldToText(p->Fetch()[0]).empty())
                            continue;
                    if (std::find(bots.begin(), bots.end(), guid) == bots.end())
                        bots.push_back(guid);
                    if (bots.size() >= 8)
                        break;
                }
            }
            else if (QueryResult r = PlayerbotsDatabase.Query(
                         "SELECT `bot_guid` FROM `playerbots_coa_soul` WHERE `persona` <> '' "
                         "ORDER BY `updated_at` DESC LIMIT 60"))
            {
                do
                {
                    uint32 guid = static_cast<uint32>(FieldToInt(r->Fetch()[0]));
                    if (OnlineBotName(guid).empty())
                        continue;
                    bots.push_back(guid);
                    if (bots.size() >= 6)
                        break;
                } while (r->NextRow());
            }
            if (bots.empty())
                throw ToolError("没有找到在线且已配置个性的机器人；可先用 bot_persona_set 配置");

            uint64 topicId = 1;
            if (QueryResult r = PlayerbotsDatabase.Query("SELECT COALESCE(MAX(`id`), 0) + 1 FROM `playerbots_coa_chat_topics`"))
                topicId = static_cast<uint64_t>(FieldToInt(r->Fetch()[0]));
            uint64 const requestId = 2000000000ULL + topicId; // 高位段，与 CoaLive 普通请求（<2000000000）隔离
            uint32 const nowSec = static_cast<uint32>(
                std::chrono::duration_cast<std::chrono::seconds>(std::chrono::system_clock::now().time_since_epoch()).count());

            std::string guidsText;
            Json names = Json::Array();
            for (uint32 guid : bots)
            {
                if (!guidsText.empty())
                    guidsText += ",";
                guidsText += std::to_string(guid);
                names.Push(Json::Str(OnlineBotName(guid)));
            }
            uint32 first = bots[0];
            std::string persona;
            if (QueryResult p = PlayerbotsDatabase.Query(
                    "SELECT `persona` FROM `playerbots_coa_soul` WHERE `bot_guid` = " + std::to_string(first)))
                persona = FieldToText(p->Fetch()[0]);
            std::string const context = "话题讨论 | 主题:" + topic + " | 频道:" + std::to_string(channel) +
                                        " | 第1轮/" + std::to_string(maxTurns) +
                                        " | 每句不超过30字 | 前面说了:（你是第一个发言的）";

            PlayerbotsDatabase.Execute(
                "INSERT INTO `playerbots_coa_chat_topics` (`id`, `topic`, `channel`, `bot_guids`, `max_turns`, "
                "`turn`, `cursor`, `recent_lines`, `state`, `created_at`, `updated_at`) VALUES (" +
                std::to_string(topicId) + ", '" + EscapeSql(topic) + "', " + std::to_string(channel) + ", '" +
                EscapeSql(guidsText) + "', " + std::to_string(maxTurns) +
                ", 0, 0, '', 'running', " + std::to_string(nowSec) + ", " + std::to_string(nowSec) + ")");
            PlayerbotsDatabase.Execute(
                "INSERT INTO `playerbots_coa_chat_takeover` (`id`, `bot_guid`, `bot_name`, `channel`, "
                "`fallback_text`, `persona`, `context`, `state`, `reply_text`, `created_at`, `due_at`, "
                "`topic_id`, `turn_index`, `topic_text`, `recent_lines`) VALUES (" +
                std::to_string(requestId) + ", " + std::to_string(first) + ", '" + EscapeSql(OnlineBotName(first)) +
                "', " + std::to_string(channel) + ", '', '" + EscapeSql(persona) + "', '" + EscapeSql(context) +
                "', 'pending', '', " + std::to_string(nowSec) + ", " + std::to_string(nowSec) + ", " +
                std::to_string(topicId) + ", 0, '" + EscapeSql(topic) + "', '')");

            Json out = Json::Object();
            out.Set("topicId", static_cast<int64_t>(topicId));
            out.Set("firstRequestId", static_cast<int64_t>(requestId));
            out.Set("topic", topic);
            out.Set("channel", channel);
            out.Set("maxTurns", maxTurns);
            out.Set("bots", std::move(names));
            out.Set("state", "running");
            return out;
        }

        Json ToolBotTopicStatus(Json const& args)
        {
            uint64 topicId = 0;
            TryGetUnsigned(args, "topic_id", topicId);
            std::string const where = topicId ? " WHERE `id` = " + std::to_string(topicId) : "";
            std::string const limit = topicId ? "" : " ORDER BY `id` DESC LIMIT 10";
            Json topics = Json::Array();
            if (QueryResult r = PlayerbotsDatabase.Query(
                    "SELECT `id`, `topic`, `channel`, `bot_guids`, `max_turns`, `turn`, `cursor`, "
                    "`recent_lines`, `state`, `created_at`, `updated_at` FROM `playerbots_coa_chat_topics`" +
                    where + limit))
            {
                do
                {
                    Field* f = r->Fetch();
                    Json t = Json::Object();
                    t.Set("topicId", FieldToInt(f[0]));
                    t.Set("topic", FieldToText(f[1]));
                    t.Set("channel", FieldToInt(f[2]));
                    t.Set("botGuids", FieldToText(f[3]));
                    t.Set("maxTurns", FieldToInt(f[4]));
                    t.Set("turn", FieldToInt(f[5]));
                    t.Set("cursor", FieldToInt(f[6]));
                    t.Set("recentLines", FieldToText(f[7]));
                    t.Set("state", FieldToText(f[8]));
                    t.Set("createdAt", FieldToInt(f[9]));
                    t.Set("updatedAt", FieldToInt(f[10]));
                    topics.Push(std::move(t));
                } while (r->NextRow());
            }
            Json out = Json::Object();
            out.Set("topics", std::move(topics));
            return out;
        }

        // ---------------------------------------------------------------- 工具注册表

        struct ToolDef
        {
            std::string name;
            std::string description;
            Json schema;
            std::function<Json(Json const&)> handler;
        };

        Json ParseSchema(char const* text)
        {
            Json j;
            std::string error;
            if (!Json::Parse(text, j, error))
                LOG_ERROR("module.worldmcp", "内置工具 schema 解析失败：{}", error);
            return j;
        }

        std::vector<ToolDef> const& ToolList()
        {
            static std::vector<ToolDef> const tools = {
                {
                    "server_status",
                    "读取 worldserver 当前运行状态：在线玩家数、活跃会话数、排队会话数、人数上限、MCP 端口与开关、已运行时长。",
                    ParseSchema(R"({"type":"object","properties":{},"additionalProperties":false})"),
                    &ToolServerStatus
                },
                {
                    "players_online",
                    "列出当前在线玩家（支持 name 子串过滤与分页），返回 guid、名字、账号、等级、职业/种族、地图/坐标、血量、金币、GM 等级。",
                    ParseSchema(R"({"type":"object","properties":{"limit":{"type":"integer","minimum":1,"maximum":200,"description":"返回条数上限，默认 50"},"offset":{"type":"integer","minimum":0,"description":"跳过条数，默认 0"},"name":{"type":"string","description":"按角色名子串过滤（不区分大小写）"}},"additionalProperties":false})"),
                    &ToolPlayersOnline
                },
                {
                    "player_detail",
                    "读取单个在线玩家的完整状态（位置、地图、区域、血量、金币、相位、延迟、IP、是否战斗中）。只查在线角色。",
                    ParseSchema(R"({"type":"object","properties":{"name":{"type":"string","description":"角色名（不区分大小写）"},"guid":{"type":"integer","description":"角色 guid（仅低 32 位）"}},"additionalProperties":false})"),
                    &ToolPlayerDetail
                },
                {
                    "creature_lookup",
                    "查询生物模板与刷新点：支持按 entry 或名字子串，返回模板关键字段、刷新点总数与最多 spawnLimit 个刷新点坐标。",
                    ParseSchema(R"({"type":"object","properties":{"entry":{"type":"integer","description":"生物模板 entry"},"name":{"type":"string","description":"生物名字子串"},"spawnLimit":{"type":"integer","minimum":1,"maximum":100,"description":"每个模板返回的刷新点上限，默认 20"}},"additionalProperties":false})"),
                    &ToolCreatureLookup
                },
                {
                    "gameobject_lookup",
                    "查询物件模板/刷新点：支持 spawnGuid/guid（gameobject.guid 数据库刷新行稳定 ID）、entry 或中/英文名字子串（支持 zhCN 中文名），返回中文名、掉落 ID、世界铸造标记与刷新点坐标。",
                    ParseSchema(R"({"type":"object","properties":{"entry":{"type":"integer","description":"物件模板 entry"},"guid":{"type":"integer","description":"刷新点 guid（精确查单个物件）"},"name":{"type":"string","description":"物件名字子串"},"spawnLimit":{"type":"integer","minimum":1,"maximum":100,"description":"每个模板返回的刷新点上限，默认 20"}},"additionalProperties":false})"),
                    &ToolGameObjectLookup
                },
                {
                    "quest_lookup",
                    "查询任务模板：支持任务 ID、英文标题子串或中文标题（zhCN 匹配 quest_template_locale.Title），返回中英文标题、目标、需求物品、奖励与描述。",
                    ParseSchema(R"({"type":"object","properties":{"id":{"type":"integer","description":"任务 ID"},"title":{"type":"string","description":"任务标题子串"}},"additionalProperties":false})"),
                    &ToolQuestLookup
                },
                {
                    "item_lookup",
                    "查询物品模板：支持 entry 或名字子串，返回品质、物品等级、需求等级、买价/卖价、绑定、显示 ID 与附带技能 ID。",
                    ParseSchema(R"({"type":"object","properties":{"entry":{"type":"integer","description":"物品 entry"},"name":{"type":"string","description":"物品名字子串"}},"additionalProperties":false})"),
                    &ToolItemLookup
                },
                {
                    "sql_query",
                    "对服务端数据库执行只读 SQL（只允许 SELECT/SHOW/DESCRIBE/EXPLAIN/WITH，自动禁止写入/管理关键字与多条语句），返回列名与行数据。db 可选 world / characters / auth，默认 world。",
                    ParseSchema(R"({"type":"object","properties":{"db":{"type":"string","enum":["world","characters","auth"],"description":"目标数据库，默认 world"},"sql":{"type":"string","description":"只读 SQL 语句（单条）"},"limit":{"type":"integer","minimum":1,"maximum":200,"description":"返回行数上限，默认 50，受服务端 MaxSqlRows 限制"}},"required":["sql"],"additionalProperties":false})"),
                    &ToolSqlQuery
                },
                {
                    "log_tail",
                    "读取服务端日志文件尾部：file 可选 Server.log / Errors.log / DBErrors.log / Playerbots.log / CoaBots.log / Chat.log / Auth.log / BotLoot.log；支持关键词过滤与行数限制。",
                    ParseSchema(R"({"type":"object","properties":{"file":{"type":"string","description":"日志文件名，默认 Server.log"},"lines":{"type":"integer","minimum":1,"maximum":400,"description":"返回最后多少行，默认 60"},"filter":{"type":"string","description":"只保留包含该子串的行"}},"additionalProperties":false})"),
                    &ToolLogTail
                },
                {
                    "broadcast",
                    "向所有在线玩家发送屏幕中央全服公告（需要 WorldMcp.AllowWrite = 1）。",
                    ParseSchema(R"({"type":"object","properties":{"message":{"type":"string","description":"公告文本，最长 2000 字节"}},"required":["message"],"additionalProperties":false})"),
                    &ToolBroadcast
                },
                {
                    "console_command",
                    "执行白名单控制台命令并返回输出（需要 WorldMcp.AllowWrite = 1）。允许：server info、saveall、reload config、announce <文本>、kick <角色名>。",
                    ParseSchema(R"({"type":"object","properties":{"command":{"type":"string","description":"要执行的命令，必须在白名单内"}},"required":["command"],"additionalProperties":false})"),
                    &ToolConsoleCommand
                },
                {
                    "bot_chat_stats",
                    "查看机器人聊天接管队列各状态计数、已配置个性按来源分组计数（source=1 默认/agent，source=2 玩家修改），以及接管开关是否开启。",
                    ParseSchema(R"({"type":"object","properties":{},"additionalProperties":false})"),
                    &ToolBotChatStats
                },
                {
                    "bot_persona_list",
                    "列出已配置个性的机器人（playerbots_coa_soul.persona 非空），返回 guid、在线名字、个性文本、来源与更新时间。",
                    ParseSchema(R"({"type":"object","properties":{"limit":{"type":"integer","minimum":1,"maximum":200,"description":"返回条数上限，默认 50"}},"additionalProperties":false})"),
                    &ToolBotPersonaList
                },
                {
                    "bot_persona_get",
                    "读取单个机器人的个性（按 bot_guid），含来源与 soul 原型。",
                    ParseSchema(R"({"type":"object","properties":{"guid":{"type":"integer","description":"bot_guid（playerbots_coa_soul.bot_guid）"}},"required":["guid"],"additionalProperties":false})"),
                    &ToolBotPersonaGet
                },
                {
                    "bot_persona_pending",
                    "列出在线但尚未配置个性的机器人（含 soul 原型与性格数值），供 agent 按个性补写。默认个性模板由服务端自动分配，通常为空。",
                    ParseSchema(R"({"type":"object","properties":{"limit":{"type":"integer","minimum":1,"maximum":200,"description":"返回条数上限，默认 50"}},"additionalProperties":false})"),
                    &ToolBotPersonaPending
                },
                {
                    "bot_persona_set",
                    "给机器人写个性。已有个性的机器人绝不覆盖（返回 alreadySet=true），除非玩家自己修改并显式传 player_override=true（标记 source=2，agent 之后也不能覆盖）。",
                    ParseSchema(R"({"type":"object","properties":{"guid":{"type":"integer","description":"bot_guid"},"persona":{"type":"string","description":"中文个性描述，最长 240 字节"},"player_override":{"type":"boolean","description":"仅玩家本人修改时为 true，允许覆盖已有个性"}},"required":["guid","persona"],"additionalProperties":false})"),
                    &ToolBotPersonaSet
                },
                {
                    "bot_chat_pending",
                    "拉取机器人待发言请求（state=pending/claimed），返回个性、场景上下文、兜底台词与请求 id；默认 claim=true 把返回项标记为 claimed 防止重复处理。",
                    ParseSchema(R"({"type":"object","properties":{"limit":{"type":"integer","minimum":1,"maximum":100,"description":"返回条数上限，默认 20"},"claim":{"type":"boolean","description":"是否标记 claimed，默认 true"}},"additionalProperties":false})"),
                    &ToolBotChatPending
                },
                {
                    "bot_chat_reply",
                    "按请求 id 提交 agent 为该机器人生成的聊天内容，最多 30 字（空字符串=本次保持沉默）。服务端校验后由机器人发出；45 秒未回复自动回退本地台词。",
                    ParseSchema(R"({"type":"object","properties":{"id":{"type":"integer","description":"bot_chat_pending 返回的请求 id"},"text":{"type":"string","description":"机器人要说的话，最多 30 字；空字符串代表不发言"}},"required":["id","text"],"additionalProperties":false})"),
                    &ToolBotChatReply
                },
                {
                    "bot_topic_start",
                    "发起多机器人话题讨论：围绕某件事或游戏事物，让 3~6 只在线且有个性（或 bots 指定）的机器人依次发言。服务端按 4~9 秒错峰排班，每句最多 30 字，agent 继续用 bot_chat_pending / bot_chat_reply 逐句接话。",
                    ParseSchema(R"({"type":"object","properties":{"topic":{"type":"string","description":"要讨论的事情或游戏事物"},"bots":{"type":"array","items":{"type":"integer"},"description":"可选，指定参与机器人的 bot_guid 列表（最多 8 只）"},"channel":{"type":"integer","description":"频道枚举，默认 0（/say 附近）"},"max_turns":{"type":"integer","description":"总轮数 1~5，默认 1"}},"required":["topic"],"additionalProperties":false})"),
                    &ToolBotTopicStart
                },
                {
                    "bot_topic_status",
                    "查看话题讨论进度与最近发言记录；传 topic_id 查单个话题，不传则列出最近 10 个。",
                    ParseSchema(R"({"type":"object","properties":{"topic_id":{"type":"integer","description":"可选，话题 id"}},"additionalProperties":false})"),
                    &ToolBotTopicStatus
                }
            };
            return tools;
        }

        // ---------------------------------------------------------------- JSON-RPC / HTTP 辅助

        Json MakeRpcError(Json const& id, int code, std::string const& message)
        {
            Json resp = Json::Object();
            resp.Set("jsonrpc", "2.0");
            resp.Set("id", id);
            Json err = Json::Object();
            err.Set("code", static_cast<int64_t>(code));
            err.Set("message", message);
            resp.Set("error", std::move(err));
            return resp;
        }

        Json MakeToolContent(std::string text, bool isError)
        {
            Json content = Json::Object();
            Json items = Json::Array();
            Json item = Json::Object();
            item.Set("type", "text");
            item.Set("text", std::move(text));
            items.Push(std::move(item));
            content.Set("content", std::move(items));
            if (isError)
                content.Set("isError", true);
            return content;
        }

        //By leewheel 20261226 Host/Origin 白名单、会话绑定与扩展工具索引（替换旧单一全局 Token 与 URL token 鉴权）
        //End By leewheel
        std::string HostOnlyFromHeader(std::string const& headerValue)
        {
            std::string s = ToLower(Trim(headerValue));
            if (s.empty())
                return s;
            if (s.front() == '[')
            {
                size_t const end = s.find(']');
                return end != std::string::npos ? s.substr(1, end - 1) : s;
            }
            size_t const colon = s.find(':');
            return colon != std::string::npos ? s.substr(0, colon) : s;
        }

        bool IsHostHeaderAllowed(std::string const& hostHeader, Settings const& settings)
        {
            std::string const h = HostOnlyFromHeader(hostHeader);
            if (h.empty() || h == "127.0.0.1" || h == "localhost" || h == "::1")
                return true;
            return h == ToLower(settings.bindAddress);
        }

        bool IsOriginHeaderAllowed(std::string const& origin, Settings const& settings)
        {
            std::string const o = ToLower(Trim(origin));
            if (o.empty())
                return true; // 非浏览器 MCP 客户端一般不发送 Origin
            size_t const schemeEnd = o.find("://");
            std::string rest = schemeEnd != std::string::npos ? o.substr(schemeEnd + 3) : o;
            size_t const slash = rest.find('/');
            if (slash != std::string::npos)
                rest = rest.substr(0, slash);
            return IsHostHeaderAllowed(rest, settings);
        }

        struct McpSessionInfo
        {
            std::string agentId;
            uint64_t lastSeenMs = 0;
        };

        std::mutex g_sessionMutex;
        std::unordered_map<std::string, McpSessionInfo> g_sessions;

        //By leewheel 20261228 Agent 连接上线提示节流状态（单调时钟毫秒，0 表示尚未发过）
        std::atomic<int64_t> g_lastAgentConnectNoticeMs{ 0 };

        uint64_t NowMsLocal()
        {
            return static_cast<uint64_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
                std::chrono::steady_clock::now().time_since_epoch()).count());
        }

        // Agent 完成 MCP initialize 握手且已通过鉴权后，向游戏内全服发一条小助手上线提示（带冷却窗口防刷屏）
        void NotifyAgentConnectedInGame()
        {
            Settings const st = GetSettings();
            if (!st.announceOnAgentConnect || st.agentConnectNotice.empty())
                return;

            uint64_t const nowMs = NowMsLocal();
            int64_t const cooldownMs = static_cast<int64_t>(st.agentConnectNoticeCooldownSec) * 1000LL;
            int64_t prev = g_lastAgentConnectNoticeMs.load(std::memory_order_relaxed);
            while (cooldownMs == 0 || prev == 0 || static_cast<int64_t>(nowMs) - prev >= cooldownMs)
            {
                if (g_lastAgentConnectNoticeMs.compare_exchange_weak(prev, static_cast<int64_t>(nowMs)))
                {
                    std::string const notice = st.agentConnectNotice;
                    PostWorldAction([notice]()
                    {
                        sWorldSessionMgr->SendServerMessage(SERVER_MSG_STRING, notice);
                    });
                    LOG_INFO("module.worldmcp", "MCP Agent 连接上线提示已投递世界线程：{}", notice);
                    break;
                }
                // CAS 失败说明别的线程刚发过，prev 已刷新为新时间戳，下一轮 while 条件自然拦截
            }
        }
        //End By leewheel

        std::vector<ExtToolDef> const& ExtToolList()
        {
            static std::vector<ExtToolDef> const list = BuildExtTools();
            return list;
        }

        ToolDef const* FindBuiltinTool(std::string const& name)
        {
            for (ToolDef const& tool : ToolList())
                if (tool.name == name)
                    return &tool;
            return nullptr;
        }

        ExtToolDef const* FindExtTool(std::string const& name)
        {
            for (ExtToolDef const& tool : ExtToolList())
                if (tool.name == name)
                    return &tool;
            return nullptr;
        }

        std::string GenerateSessionId()
        {
            return "wmcp-" + Sha256Hex(RandomHex(24)).substr(0, 32);
        }
    }

    HttpReply HandleHttpRequest(IncomingRequest const& request)
    {
        auto makeJsonReply = [](int status, std::string body, std::string sessionId = std::string()) -> HttpReply
        {
            HttpReply r;
            r.status = status;
            r.body = std::move(body);
            r.sessionId = std::move(sessionId);
            if (body.empty())
                r.contentType.clear();
            return r;
        };

        std::string method = ToUpper(request.method);
        std::string target = request.target;
        size_t qpos = target.find('?');
        if (qpos != std::string::npos)
            target.resize(qpos);
        while (target.size() > 1 && target.back() == '/')
            target.pop_back();

        Settings settings = GetSettings();

        if (method == "GET" && target == "/health")
        {
            Json health = Json::Object();
            health.Set("ok", true);
            health.Set("name", McpServerName);
            health.Set("version", McpServerVersion);
            health.Set("uptimeSeconds", static_cast<int64_t>(UptimeSeconds()));
            health.Set("writeEnabled", settings.allowWrite);
            health.Set("toolCount", static_cast<int64_t>(ToolList().size() + ExtToolList().size()));
            return makeJsonReply(200, health.Dump());
        }

        // 安全头校验：Host 白名单防 DNS rebinding，Origin 非本机拒绝（防网页 CSRF）
        if (!IsHostHeaderAllowed(request.host, settings))
        {
            Json err = Json::Object();
            err.Set("error", "拒绝访问：Host 头不在本机白名单内");
            return makeJsonReply(403, err.Dump());
        }
        if (!IsOriginHeaderAllowed(request.origin, settings))
        {
            Json err = Json::Object();
            err.Set("error", "拒绝访问：Origin 跨站来源不被本机 MCP 允许");
            return makeJsonReply(403, err.Dump());
        }

        if (target != "/mcp")
        {
            Json err = Json::Object();
            err.Set("error", "未知路径：" + target + "（MCP 端点为 /mcp，健康检查为 /health）");
            return makeJsonReply(404, err.Dump());
        }

        // 强制通过自定义头 API Key 鉴权（取消 ?token= 参数，空令牌不再放行）
        Caller caller;
        std::string authError;
        if (!Authenticate(request, caller, authError))
        {
            Json err = Json::Object();
            err.Set("error", authError);
            return makeJsonReply(401, err.Dump());
        }

        if (!CheckRateLimit(caller))
        {
            Json err = Json::Object();
            err.Set("error", "请求过于频繁：已超过该 API Key 每分钟调用次数上限，请稍后重试");
            return makeJsonReply(429, err.Dump());
        }

        if (method == "DELETE")
        {
            if (!request.sessionHeader.empty())
            {
                std::lock_guard<std::mutex> lock(g_sessionMutex);
                auto it = g_sessions.find(request.sessionHeader);
                if (it != g_sessions.end() && (it->second.agentId == caller.agentId || caller.IsAdmin()))
                    g_sessions.erase(it);
            }
            return makeJsonReply(200, "{\"ok\":true}");
        }

        if (method != "POST")
        {
            return makeJsonReply(405, "{\"error\":\"MCP 端点只接受 POST 请求（本服务不提供服务端 SSE 推送流）\"}");
        }

        Json message;
        std::string parseError;
        if (!Json::Parse(request.body, message, parseError) || !message.IsObject())
        {
            Json err = Json::Object();
            err.Set("jsonrpc", "2.0");
            err.Set("id", Json());
            Json e = Json::Object();
            e.Set("code", static_cast<int64_t>(-32700));
            e.Set("message", parseError.empty() ? "请求体必须是 JSON 对象" : "JSON 解析失败：" + parseError);
            err.Set("error", std::move(e));
            return makeJsonReply(400, err.Dump());
        }

        std::string rpcMethod = message.GetString("method", "");
        Json const* idPtr = message.Find("id");
        bool isNotification = (idPtr == nullptr) || StartsWith(rpcMethod, "notifications/");
        if (isNotification)
        {
            if (rpcMethod == "notifications/initialized" && !request.sessionHeader.empty())
            {
                std::lock_guard<std::mutex> lock(g_sessionMutex);
                auto it = g_sessions.find(request.sessionHeader);
                if (it != g_sessions.end() && it->second.agentId == caller.agentId)
                    it->second.lastSeenMs = NowMsLocal();
            }
            return makeJsonReply(202, std::string());
        }

        Json id = *idPtr;
        if (rpcMethod.empty())
            return makeJsonReply(400, MakeRpcError(id, -32600, "无效的 JSON-RPC 请求：缺少 method").Dump());

        Json const* paramsPtr = message.Find("params");
        Json params = (paramsPtr && paramsPtr->IsObject()) ? *paramsPtr : Json::Object();

        if (rpcMethod == "initialize")
        {
            std::string clientVersion = params.GetString("protocolVersion", "2025-03-26");
            std::string const negotiated = (clientVersion == "2025-03-26" || clientVersion == "2024-11-05" ||
                                            clientVersion == "2025-06-18") ? clientVersion : "2025-03-26";

            std::string const sessionId = GenerateSessionId();
            {
                std::lock_guard<std::mutex> lock(g_sessionMutex);
                uint64_t const nowMs = NowMsLocal();
                for (auto it = g_sessions.begin(); it != g_sessions.end();)
                {
                    if (nowMs > it->second.lastSeenMs && nowMs - it->second.lastSeenMs > 1800000ULL)
                        it = g_sessions.erase(it);
                    else
                        ++it;
                }
                g_sessions[sessionId] = { caller.agentId, nowMs };
            }
            //By leewheel 20261228 Agent 连接上线提示（鉴权通过并创建会话后触发）
            NotifyAgentConnectedInGame();
            //End By leewheel

            Json result = Json::Object();
            result.Set("protocolVersion", negotiated);
            Json toolsCap = Json::Object();
            toolsCap.Set("listChanged", false);
            Json caps = Json::Object();
            caps.Set("tools", std::move(toolsCap));
            result.Set("capabilities", std::move(caps));
            Json info = Json::Object();
            info.Set("name", McpServerName);
            info.Set("version", McpServerVersion);
            result.Set("serverInfo", std::move(info));
            result.Set("instructions",
                "worldserver MCP 2.0：① 玩家在游戏内输入 .小助手 <描述> 提交反馈（自动带坐标、周边 GameObject/世界铸造高度信息、任务进度与掉落链）。"
                "② 处理反馈的标准流程：agent_register 报到 → feedback_poll（或 feedback_claim）原子认领 → 用 feedback_get / quest_diagnose / placement_check 深入取证 → "
                "按修复时机分流：live_safe 用 repair_grant_item（受防超发护栏）；等玩家下线则 feedback_transition 改为 waiting_player_logout 并提交 waitingPlayerGuids，服务端在确认玩家离线后自动推进为 ready_to_fix，"
                "再调 offline_repair_permit + offline_repair_execute 做白名单事务修复；需改源码/DBC/批量刷新点则改代码与幂等迁移后用 repair_submit_artifact 登记为 awaiting_maintenance，绝不自行重启服务。"
                "③ 反馈进度可 feedback_reply / feedback_transition 通知玩家，终态必须 repair_complete 附 verifyJson 验证证据。"
                "④ 机器人聊天接管工具（bot_*）需在 bot:manage scope 下使用。严禁向非本进程连接池的库写入数据。");
            Json resp = Json::Object();
            resp.Set("jsonrpc", "2.0");
            resp.Set("id", id);
            resp.Set("result", std::move(result));
            return makeJsonReply(200, resp.Dump(), sessionId);
        }

        // 非 initialize 请求若携带 Mcp-Session-Id，校验会话存在且与当前 Key 的 agentId 一致（防会话盗用）
        if (!request.sessionHeader.empty())
        {
            std::lock_guard<std::mutex> lock(g_sessionMutex);
            auto it = g_sessions.find(request.sessionHeader);
            if (it == g_sessions.end())
            {
                return makeJsonReply(404, MakeRpcError(id, -32001, "MCP 会话不存在或已过期，请重新发送 initialize").Dump());
            }
            if (it->second.agentId != caller.agentId && !caller.IsAdmin())
            {
                Json err = Json::Object();
                err.Set("error", "会话不属于当前调用方身份");
                return makeJsonReply(403, err.Dump());
            }
            it->second.lastSeenMs = NowMsLocal();
        }

        if (rpcMethod == "ping")
        {
            Json resp = Json::Object();
            resp.Set("jsonrpc", "2.0");
            resp.Set("id", id);
            resp.Set("result", Json::Object());
            return makeJsonReply(200, resp.Dump());
        }

        if (rpcMethod == "tools/list")
        {
            Json tools = Json::Array();
            for (ToolDef const& tool : ToolList())
            {
                if (!IsToolVisible(caller, tool.name))
                    continue;
                Json t = Json::Object();
                t.Set("name", tool.name);
                t.Set("description", tool.description);
                t.Set("inputSchema", tool.schema);
                tools.Push(std::move(t));
            }
            for (ExtToolDef const& tool : ExtToolList())
            {
                if (!IsToolVisible(caller, tool.name))
                    continue;
                Json t = Json::Object();
                t.Set("name", tool.name);
                t.Set("description", tool.description);
                t.Set("inputSchema", tool.schema);
                tools.Push(std::move(t));
            }
            Json result = Json::Object();
            result.Set("tools", std::move(tools));
            Json resp = Json::Object();
            resp.Set("jsonrpc", "2.0");
            resp.Set("id", id);
            resp.Set("result", std::move(result));
            return makeJsonReply(200, resp.Dump());
        }

        if (rpcMethod == "tools/call")
        {
            std::string name = params.GetString("name", "");
            Json args = Json::Object();
            if (Json const* a = params.Find("arguments"); a && a->IsObject())
                args = *a;

            ToolDef const* builtin = FindBuiltinTool(name);
            ExtToolDef const* ext = builtin ? nullptr : FindExtTool(name);
            if (!builtin && !ext)
                return makeJsonReply(200, MakeRpcError(id, -32602, "未知工具：" + name).Dump());

            uint64_t const ticketIdForAudit = static_cast<uint64_t>(args.GetInt("id", 0));
            auto const tStart = std::chrono::steady_clock::now();
            auto durationMs = [&tStart]() -> uint32_t
            {
                return static_cast<uint32_t>(std::chrono::duration_cast<std::chrono::milliseconds>(
                    std::chrono::steady_clock::now() - tStart).count());
            };

            std::string denyReason;
            if (!IsToolCallAllowed(caller, name, args, denyReason))
            {
                RecordAudit(caller, name, ticketIdForAudit, false, durationMs(), denyReason);
                Json content = MakeToolContent(denyReason, true);
                Json resp = Json::Object();
                resp.Set("jsonrpc", "2.0");
                resp.Set("id", id);
                resp.Set("result", std::move(content));
                return makeJsonReply(200, resp.Dump());
            }

            Json content;
            bool ok = true;
            std::string errMsg;
            try
            {
                Json output = builtin ? builtin->handler(args) : ext->handler(args, caller);
                std::string const textDump = output.Dump();
                content = MakeToolContent(textDump, false);
                if (output.IsObject())
                    content.Set("structuredContent", std::move(output));
                else
                {
                    Json wrap = Json::Object();
                    wrap.Set("result", std::move(output));
                    content.Set("structuredContent", std::move(wrap));
                }
            }
            catch (ToolError const& e)
            {
                ok = false;
                errMsg = e.what();
                content = MakeToolContent(errMsg, true);
            }
            catch (McpToolError const& e)
            {
                ok = false;
                errMsg = e.what();
                content = MakeToolContent(errMsg, true);
            }
            catch (std::exception const& e)
            {
                ok = false;
                errMsg = std::string("工具执行异常：") + e.what();
                content = MakeToolContent(errMsg, true);
            }

            // 审计绝不记录工具返回内容（避免把 agent_key_issue 的明文 apiKey 写进审计表）
            std::string auditSummary = ok ? std::string("调用成功") : TruncateText(errMsg, 200);
            if (ok && name != "agent_key_issue" && ticketIdForAudit)
                auditSummary = "成功处理工单 #" + std::to_string(ticketIdForAudit);
            RecordAudit(caller, name, ticketIdForAudit, ok, durationMs(), auditSummary);

            Json resp = Json::Object();
            resp.Set("jsonrpc", "2.0");
            resp.Set("id", id);
            resp.Set("result", std::move(content));
            return makeJsonReply(200, resp.Dump());
        }

        return makeJsonReply(200, MakeRpcError(id, -32601, "不支持的方法：" + rpcMethod).Dump());
    }
}
