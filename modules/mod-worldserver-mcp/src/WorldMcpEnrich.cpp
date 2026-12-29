#include "WorldMcpContext.h"
#include "WorldMcpAuth.h"
#include "DatabaseEnv.h"
#include "QueryResult.h"

#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdlib>
#include <unordered_map>
#include <unordered_set>

//By leewheel 20261226 后台线程对快照做 locale 中文名、掉落预览、世界铸造领取状态与任务诊断富化
//End By leewheel
namespace WorldMcp
{
    namespace Context
    {
        namespace
        {
            int64_t FieldI64(Field const& f)
            {
                if (f.IsNull())
                    return 0;
                std::string const s = f.Get<std::string>();
                return s.empty() ? 0 : std::strtoll(s.c_str(), nullptr, 10);
            }

            std::string FieldStr(Field const& f)
            {
                return f.IsNull() ? std::string() : f.Get<std::string>();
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

            std::string LowerAscii(std::string s)
            {
                for (char& c : s)
                    c = static_cast<char>(std::tolower(static_cast<unsigned char>(c)));
                return s;
            }

            std::string Utf8SafePrefix(std::string const& s, size_t maxBytes)
            {
                if (s.size() <= maxBytes)
                    return s;
                size_t pos = maxBytes;
                while (pos > 0 && (static_cast<unsigned char>(s[pos]) & 0xC0) == 0x80)
                    --pos;
                return s.substr(0, pos);
            }

            std::vector<uint32_t> ExtractLinkIds(std::string const& raw, std::string const& tag)
            {
                std::vector<uint32_t> out;
                size_t pos = 0;
                while ((pos = raw.find(tag, pos)) != std::string::npos)
                {
                    pos += tag.size();
                    uint64_t val = 0;
                    bool any = false;
                    while (pos < raw.size() && raw[pos] >= '0' && raw[pos] <= '9')
                    {
                        any = true;
                        val = val * 10 + static_cast<uint64_t>(raw[pos] - '0');
                        if (val > 0xFFFFFFFFULL)
                            val = 0xFFFFFFFFULL;
                        ++pos;
                    }
                    if (any && val > 0)
                        out.push_back(static_cast<uint32_t>(val));
                }
                return out;
            }

            // 提取用于标题匹配的候选关键词（书名号片段 + “任务XX不能”句式片段 + 精简后的正文）
            std::vector<std::string> ExtractKeywords(std::string const& cleanText)
            {
                std::vector<std::string> kws;
                auto addKw = [&kws](std::string s)
                {
                    s = CleanChatText(s);
                    // 去掉首尾空白
                    while (!s.empty() && s.front() == ' ')
                        s.erase(s.begin());
                    while (!s.empty() && s.back() == ' ')
                        s.pop_back();
                    if (s.size() < 3 || s.size() > 90)
                        return;
                    if (std::find(kws.begin(), kws.end(), s) == kws.end())
                        kws.push_back(s);
                };

                char const* const openers[] = { "《", "【", "「" };
                char const* const closers[] = { "》", "】", "」" };
                for (int i = 0; i < 3; ++i)
                {
                    size_t pos = 0;
                    while ((pos = cleanText.find(openers[i], pos)) != std::string::npos)
                    {
                        size_t const start = pos + std::string(openers[i]).size();
                        size_t const end = cleanText.find(closers[i], start);
                        if (end == std::string::npos)
                            break;
                        addKw(cleanText.substr(start, end - start));
                        pos = end + std::string(closers[i]).size();
                    }
                }

                size_t const tPos = cleanText.find("任务");
                if (tPos != std::string::npos)
                {
                    std::string rest = cleanText.substr(tPos + 6); // “任务”为 6 字节 UTF-8
                    // 去掉“XXX任务”前置名称情形：若任务在句中靠后，前面 2~20 字也可能是任务名，暂用任务后片段优先
                    std::string phrase = rest;
                    char const* const stops[] = { "不能", "无法", "不掉", "没掉", "交不了", "完不成", "请", "，", "。", ",", ".", "帮" };
                    size_t cut = std::string::npos;
                    for (char const* st : stops)
                    {
                        size_t const p = phrase.find(st);
                        if (p != std::string::npos && (cut == std::string::npos || p < cut))
                            cut = p;
                    }
                    if (cut != std::string::npos)
                        phrase = phrase.substr(0, cut);
                    phrase = Utf8SafePrefix(phrase, 40);
                    addKw(phrase);
                }

                if (cleanText.size() <= 60)
                    addKw(cleanText);
                if (kws.size() > 4)
                    kws.resize(4);
                return kws;
            }

        }

        std::string EscapeSqlStr(std::string const& s)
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

        std::unordered_map<uint32_t, std::string> LoadZhNames(uint32_t kind, std::vector<uint32_t> const& ids)
        {
            std::unordered_map<uint32_t, std::string> out;
            if (ids.empty())
                return out;

            char const* table = "quest_template_locale";
            char const* keyCol = "ID";
            char const* valCol = "Title";
            switch (kind)
            {
                case 0: table = "quest_template_locale"; keyCol = "ID"; valCol = "Title"; break;
                case 1: table = "item_template_locale"; keyCol = "ID"; valCol = "Name"; break;
                case 2: table = "gameobject_template_locale"; keyCol = "entry"; valCol = "name"; break;
                case 3: table = "creature_template_locale"; keyCol = "entry"; valCol = "Name"; break;
                default: return out;
            }

            std::vector<uint32_t> uniq;
            std::unordered_set<uint32_t> seen;
            for (uint32_t id : ids)
                if (id && seen.insert(id).second)
                    uniq.push_back(id);

            for (size_t base = 0; base < uniq.size(); base += 250)
            {
                size_t const end = std::min(uniq.size(), base + 250);
                std::vector<uint32_t> chunk(uniq.begin() + base, uniq.begin() + end);
                std::string const sql = std::string("SELECT `") + keyCol + "`, `" + valCol + "` FROM `" + table +
                    "` WHERE `locale` = 'zhCN' AND `" + keyCol + "` IN (" + JoinUInts(chunk) + ")";
                if (QueryResult r = WorldDatabase.Query(sql))
                    do
                    {
                        Field* f = r->Fetch();
                        uint32_t const id = static_cast<uint32_t>(FieldI64(f[0]));
                        std::string const name = FieldStr(f[1]);
                        if (!name.empty())
                            out[id] = name;
                    } while (r->NextRow());
            }
            return out;
        }

        EnrichResult EnrichSnapshot(Json core)
        {
            EnrichResult res;
            Json const* playerPtr = core.Find("player");
            if (!playerPtr || !playerPtr->IsObject())
                return res;
            Json const& player = *playerPtr;
            uint32_t const pGuid = static_cast<uint32_t>(player.GetInt("charGuid", 0));
            uint32_t const mapId = static_cast<uint32_t>(player.GetInt("mapId", 0));
            float const px = static_cast<float>(player.GetDouble("x", 0));
            float const py = static_cast<float>(player.GetDouble("y", 0));
            float const pz = static_cast<float>(player.GetDouble("z", 0));
            std::string const cleanText = core.GetString("cleanText", "");
            std::string const rawText = core.GetString("rawText", "");
            std::string category = core.GetString("category", "other");

            // 玩家当前已接任务集合与 map 方便优先匹配
            std::unordered_map<uint32_t, bool> activeQuestSet;
            std::vector<uint32_t> activeIds;
            if (Json const* aq = core.Find("activeQuests"))
            {
                for (Json const& q : aq->Items())
                {
                    uint32_t const qid = static_cast<uint32_t>(q.GetInt("questId", 0));
                    if (qid)
                    {
                        activeQuestSet[qid] = true;
                        activeIds.push_back(qid);
                    }
                }
            }

            // 1) 解析任务/物品超链接精确 ID
            auto qLinkIds = ExtractLinkIds(rawText, "|Hquest:");
            auto iLinkIds = ExtractLinkIds(rawText, "|Hitem:");

            // 2) 关键词模糊候选匹配（zhCN locale 标题 + 英文标题）
            std::vector<uint32_t> candQuestIds;
            Json questCandidates = Json::Array();
            std::unordered_map<uint32_t, std::string> candTitleZh, candTitleEn;
            std::unordered_map<uint32_t, std::string> candMatchBy;

            for (uint32_t qid : qLinkIds)
            {
                if (std::find(candQuestIds.begin(), candQuestIds.end(), qid) == candQuestIds.end())
                    candQuestIds.push_back(qid);
            }

            auto kws = ExtractKeywords(cleanText);
            for (std::string const& kw : kws)
            {
                if (candQuestIds.size() >= 12)
                    break;
                std::string const esc = EscapeSqlStr(kw);
                std::string const sql =
                    "SELECT `q`.`ID`, `q`.`LogTitle`, `l`.`Title` FROM `quest_template` `q` "
                    "LEFT JOIN `quest_template_locale` `l` ON `l`.`ID` = `q`.`ID` AND `l`.`locale` = 'zhCN' "
                    "WHERE `l`.`Title` LIKE '%" + esc + "%' OR `q`.`LogTitle` LIKE '%" + esc + "%' "
                    "ORDER BY (`l`.`Title` = '" + esc + "') DESC, CHAR_LENGTH(`l`.`Title`) ASC LIMIT 5";
                if (QueryResult r = WorldDatabase.Query(sql))
                    do
                    {
                        Field* f = r->Fetch();
                        uint32_t const qid = static_cast<uint32_t>(FieldI64(f[0]));
                        candTitleEn[qid] = FieldStr(f[1]);
                        if (!FieldStr(f[2]).empty())
                            candTitleZh[qid] = FieldStr(f[2]);
                        if (!candMatchBy.count(qid))
                            candMatchBy[qid] = (FieldStr(f[2]) == kw) ? "exact_zh" : (FieldStr(f[1]).find(kw) != std::string::npos ? "like_en" : "like_zh");
                        if (std::find(candQuestIds.begin(), candQuestIds.end(), qid) == candQuestIds.end())
                            candQuestIds.push_back(qid);
                    } while (r->NextRow());
            }

            // 给超链接任务补标题
            auto linkTitlesZh = LoadZhNames(0, qLinkIds);
            for (uint32_t qid : qLinkIds)
            {
                if (linkTitlesZh.count(qid))
                    candTitleZh[qid] = linkTitlesZh[qid];
            }

            // 排序优先级：超链接精确 > 玩家当前已接任务 > 其他候选
            auto priorityOf = [&](uint32_t qid)
            {
                int score = 100;
                if (std::find(qLinkIds.begin(), qLinkIds.end(), qid) != qLinkIds.end())
                    score -= 100;
                if (activeQuestSet.count(qid))
                    score -= 30;
                if (candMatchBy[qid] == "exact_zh")
                    score -= 10;
                return score;
            };
            std::sort(candQuestIds.begin(), candQuestIds.end(), [&](uint32_t a, uint32_t b) { return priorityOf(a) < priorityOf(b); });

            Json linkQArr = Json::Array();
            for (uint32_t qid : qLinkIds)
                linkQArr.Push(static_cast<int64_t>(qid));
            for (uint32_t qid : candQuestIds)
            {
                if (questCandidates.Size() >= 8)
                    break;
                Json c = Json::Object();
                c.Set("id", static_cast<int64_t>(qid));
                c.Set("titleZh", candTitleZh.count(qid) ? candTitleZh[qid] : std::string());
                c.Set("titleEn", candTitleEn.count(qid) ? candTitleEn[qid] : std::string());
                c.Set("matchBy", std::find(qLinkIds.begin(), qLinkIds.end(), qid) != qLinkIds.end() ? "hyperlink" :
                                  (candMatchBy.count(qid) ? candMatchBy[qid] : std::string("exact_id")));
                c.Set("inPlayerActiveQuests", activeQuestSet.count(qid) > 0);
                questCandidates.Push(std::move(c));
            }

            // 物品候选
            std::vector<uint32_t> candItemIds;
            Json itemCandidates = Json::Array();
            for (uint32_t iid : iLinkIds)
                if (std::find(candItemIds.begin(), candItemIds.end(), iid) == candItemIds.end())
                    candItemIds.push_back(iid);
            for (std::string const& kw : kws)
            {
                if (candItemIds.size() >= 8)
                    break;
                std::string const esc = EscapeSqlStr(kw);
                if (QueryResult r = WorldDatabase.Query(
                        "SELECT `i`.`entry`, `i`.`name`, `l`.`Name` FROM `item_template` `i` "
                        "LEFT JOIN `item_template_locale` `l` ON `l`.`ID` = `i`.`entry` AND `l`.`locale` = 'zhCN' "
                        "WHERE `l`.`Name` LIKE '%" + esc + "%' OR `i`.`name` LIKE '%" + esc + "%' LIMIT 5"))
                    do
                    {
                        Field* f = r->Fetch();
                        uint32_t const iid = static_cast<uint32_t>(FieldI64(f[0]));
                        if (std::find(candItemIds.begin(), candItemIds.end(), iid) == candItemIds.end())
                            candItemIds.push_back(iid);
                        Json c = Json::Object();
                        c.Set("id", static_cast<int64_t>(iid));
                        c.Set("nameEn", FieldStr(f[1]));
                        c.Set("nameZh", FieldStr(f[2]));
                        c.Set("matchBy", std::find(iLinkIds.begin(), iLinkIds.end(), iid) != iLinkIds.end() ? "hyperlink" : "like");
                        itemCandidates.Push(std::move(c));
                    } while (r->NextRow());
            }
            // 为纯超链接物品补中文名
            auto linkItemZh = LoadZhNames(1, iLinkIds);
            Json finalItemCandidates = Json::Array();
            for (uint32_t iid : candItemIds)
            {
                if (finalItemCandidates.Size() >= 8)
                    break;
                bool added = false;
                for (Json const& c : itemCandidates.Items())
                    if (static_cast<uint32_t>(c.GetInt("id", 0)) == iid)
                    {
                        finalItemCandidates.Push(c);
                        added = true;
                        break;
                    }
                if (!added)
                {
                    Json c = Json::Object();
                    c.Set("id", static_cast<int64_t>(iid));
                    c.Set("nameZh", linkItemZh.count(iid) ? linkItemZh[iid] : std::string());
                    c.Set("matchBy", "hyperlink");
                    finalItemCandidates.Push(std::move(c));
                }
            }
            Json linkIArr = Json::Array();
            for (uint32_t iid : iLinkIds)
                linkIArr.Push(static_cast<int64_t>(iid));

            Json mentioned = Json::Object();
            mentioned.Set("questIdsByLink", std::move(linkQArr));
            mentioned.Set("questCandidates", std::move(questCandidates));
            mentioned.Set("itemIdsByLink", std::move(linkIArr));
            mentioned.Set("itemCandidates", std::move(finalItemCandidates));
            core.Set("mentioned", std::move(mentioned));

            if (!candQuestIds.empty())
            {
                res.primaryQuestId = candQuestIds.front();
                for (size_t i = 0; i < candQuestIds.size() && res.relatedQuestIds.size() < 2; ++i)
                    res.relatedQuestIds.push_back(candQuestIds[i]);
            }

            // 3) activeQuests 补中文标题
            auto aqTitles = LoadZhNames(0, activeIds);
            if (Json const* aqOld = core.Find("activeQuests"))
            {
                Json rebuilt = Json::Array();
                for (Json const& q : aqOld->Items())
                {
                    Json copy = q;
                    uint32_t const qid = static_cast<uint32_t>(q.GetInt("questId", 0));
                    copy.Set("titleZh", aqTitles.count(qid) ? aqTitles[qid] : std::string());
                    rebuilt.Push(std::move(copy));
                }
                core.Set("activeQuests", std::move(rebuilt));
            }

            // 4) nearbyGameObjects 富化：中文名、DB 行坐标/Comment、世界铸造领取状态、掉落预览
            if (Json const* goOld = core.Find("nearbyGameObjects"))
            {
                std::vector<uint32_t> goEntries, spawnIds, lootIds, wfSpawnIds;
                for (Json const& g : goOld->Items())
                {
                    uint32_t const e = static_cast<uint32_t>(g.GetInt("entry", 0));
                    uint32_t const sg = static_cast<uint32_t>(g.GetInt("spawnGuid", 0));
                    uint32_t const lid = static_cast<uint32_t>(g.GetInt("lootId", 0));
                    if (e) goEntries.push_back(e);
                    if (sg) spawnIds.push_back(sg);
                    if (lid && std::find(lootIds.begin(), lootIds.end(), lid) == lootIds.end() && lootIds.size() < 25)
                        lootIds.push_back(lid);
                    if (g.GetBool("isWorldforgedPickup", false) && sg)
                        wfSpawnIds.push_back(sg);
                }

                auto goNamesZh = LoadZhNames(2, goEntries);

                struct DbGoRow { double x = 0, y = 0, z = 0, o = 0; std::string comment; bool found = false; };
                std::unordered_map<uint32_t, DbGoRow> dbRows;
                for (size_t base = 0; base < spawnIds.size(); base += 150)
                {
                    size_t const end = std::min(spawnIds.size(), base + 150);
                    std::vector<uint32_t> chunk(spawnIds.begin() + base, spawnIds.begin() + end);
                    if (QueryResult r = WorldDatabase.Query(
                            "SELECT `guid`, `position_x`, `position_y`, `position_z`, `orientation`, `Comment` "
                            "FROM `gameobject` WHERE `guid` IN (" + JoinUInts(chunk) + ")"))
                        do
                        {
                            Field* f = r->Fetch();
                            DbGoRow row;
                            row.found = true;
                            row.x = std::strtod(FieldStr(f[1]).c_str(), nullptr);
                            row.y = std::strtod(FieldStr(f[2]).c_str(), nullptr);
                            row.z = std::strtod(FieldStr(f[3]).c_str(), nullptr);
                            row.o = std::strtod(FieldStr(f[4]).c_str(), nullptr);
                            row.comment = FieldStr(f[5]);
                            dbRows[static_cast<uint32_t>(FieldI64(f[0]))] = row;
                        } while (r->NextRow());
                }

                std::unordered_set<uint32_t> lootedWfSpawns;
                for (size_t base = 0; base < wfSpawnIds.size(); base += 150)
                {
                    size_t const end = std::min(wfSpawnIds.size(), base + 150);
                    std::vector<uint32_t> chunk(wfSpawnIds.begin() + base, wfSpawnIds.begin() + end);
                    if (QueryResult r = CharacterDatabase.Query(
                            "SELECT `spawn_id` FROM `character_worldforged_loot` WHERE `guid` = " + std::to_string(pGuid) +
                            " AND `spawn_id` IN (" + JoinUInts(chunk) + ")"))
                        do
                        {
                            lootedWfSpawns.insert(static_cast<uint32_t>(FieldI64(r->Fetch()[0])));
                        } while (r->NextRow());
                }

                // 简单直接地生成掉落预览：每个 lootId 用 BuildBatchGoLootPreviews 的单条查询结果拼装
                std::unordered_map<uint32_t, Json> lootPreviewMap;
                for (uint32_t lid : lootIds)
                {
                    Json arr = Json::Array();
                    std::vector<std::pair<uint32_t, int64_t>> itemRefs; // item, ref
                    if (QueryResult r = WorldDatabase.Query(
                            "SELECT `Item`, `Reference`, `Chance`, `GroupId`, `QuestRequired`, `MinCount`, `MaxCount` "
                            "FROM `gameobject_loot_template` WHERE `Entry` = " + std::to_string(lid)))
                        do
                        {
                            Field* f = r->Fetch();
                            int64_t const item = FieldI64(f[0]);
                            int64_t const ref = FieldI64(f[1]);
                            if (ref == 0 && item > 0 && arr.Size() < 25)
                            {
                                Json it = Json::Object();
                                it.Set("item", item);
                                it.Set("chance", std::strtod(FieldStr(f[2]).c_str(), nullptr));
                                it.Set("groupId", FieldI64(f[3]));
                                it.Set("questRequired", FieldI64(f[4]));
                                it.Set("minCount", FieldI64(f[5]));
                                it.Set("maxCount", FieldI64(f[6]));
                                it.Set("viaReference", false);
                                arr.Push(std::move(it));
                            }
                            else if (ref > 0)
                                itemRefs.emplace_back(0, ref);
                        } while (r->NextRow());

                    std::vector<uint32_t> refIds;
                    for (auto const& pr : itemRefs)
                        refIds.push_back(static_cast<uint32_t>(pr.second));
                    if (!refIds.empty() && arr.Size() < 25)
                    {
                        if (QueryResult r = WorldDatabase.Query(
                                "SELECT `Entry`, `Item`, `Reference`, `Chance`, `GroupId`, `QuestRequired`, `MinCount`, `MaxCount` "
                                "FROM `reference_loot_template` WHERE `Entry` IN (" + JoinUInts(refIds) + ") LIMIT 80"))
                            do
                            {
                                Field* f = r->Fetch();
                                int64_t const item = FieldI64(f[1]);
                                int64_t const ref = FieldI64(f[2]);
                                if (ref == 0 && item > 0 && arr.Size() < 25)
                                {
                                    Json it = Json::Object();
                                    it.Set("item", item);
                                    it.Set("chance", std::strtod(FieldStr(f[3]).c_str(), nullptr));
                                    it.Set("groupId", FieldI64(f[4]));
                                    it.Set("questRequired", FieldI64(f[5]));
                                    it.Set("minCount", FieldI64(f[6]));
                                    it.Set("maxCount", FieldI64(f[7]));
                                    it.Set("viaReference", true);
                                    arr.Push(std::move(it));
                                }
                            } while (r->NextRow());
                    }

                    // 给本 loot 预览补物品中文名
                    std::vector<uint32_t> idsToName;
                    for (Json const& it : arr.Items())
                        idsToName.push_back(static_cast<uint32_t>(it.GetInt("item", 0)));
                    auto inames = LoadZhNames(1, idsToName);
                    Json withNames = Json::Array();
                    for (Json const& it : arr.Items())
                    {
                        Json copy = it;
                        uint32_t const iid = static_cast<uint32_t>(it.GetInt("item", 0));
                        copy.Set("itemNameZh", inames.count(iid) ? inames[iid] : std::string());
                        withNames.Push(std::move(copy));
                    }
                    lootPreviewMap[lid] = std::move(withNames);
                }

                Json rebuilt = Json::Array();
                for (Json const& g : goOld->Items())
                {
                    Json copy = g;
                    uint32_t const entry = static_cast<uint32_t>(g.GetInt("entry", 0));
                    uint32_t const sg = static_cast<uint32_t>(g.GetInt("spawnGuid", 0));
                    uint32_t const lid = static_cast<uint32_t>(g.GetInt("lootId", 0));
                    copy.Set("nameZh", goNamesZh.count(entry) ? goNamesZh[entry] : g.GetString("nameEn", ""));
                    if (dbRows.count(sg) && dbRows[sg].found)
                    {
                        Json dbp = Json::Object();
                        dbp.Set("x", std::round(dbRows[sg].x * 100.0) / 100.0);
                        dbp.Set("y", std::round(dbRows[sg].y * 100.0) / 100.0);
                        dbp.Set("z", std::round(dbRows[sg].z * 100.0) / 100.0);
                        dbp.Set("o", std::round(dbRows[sg].o * 100.0) / 100.0);
                        copy.Set("dbSpawnPosition", std::move(dbp));
                        copy.Set("comment", dbRows[sg].comment);
                    }
                    if (lid && lootPreviewMap.count(lid))
                        copy.Set("lootPreview", lootPreviewMap[lid]);
                    if (g.GetBool("isWorldforgedPickup", false))
                    {
                        Json wf = Json::Object();
                        wf.Set("alreadyLootedByReporter", lootedWfSpawns.count(sg) > 0);
                        wf.Set("comment", dbRows.count(sg) ? dbRows[sg].comment : std::string());
                        copy.Set("worldforged", std::move(wf));
                    }
                    rebuilt.Push(std::move(copy));
                }
                core.Set("nearbyGameObjects", std::move(rebuilt));
            }

            // 5) nearbyCreatures 补中文名与 lootId
            if (Json const* crOld = core.Find("nearbyCreatures"))
            {
                std::vector<uint32_t> crEntries;
                for (Json const& c : crOld->Items())
                    crEntries.push_back(static_cast<uint32_t>(c.GetInt("entry", 0)));
                auto crNamesZh = LoadZhNames(3, crEntries);
                std::unordered_map<uint32_t, uint32_t> crLootIds;
                if (!crEntries.empty())
                    if (QueryResult r = WorldDatabase.Query(
                            "SELECT `entry`, `lootid` FROM `creature_template` WHERE `entry` IN (" + JoinUInts(crEntries) + ")"))
                        do
                        {
                            Field* f = r->Fetch();
                            crLootIds[static_cast<uint32_t>(FieldI64(f[0]))] = static_cast<uint32_t>(FieldI64(f[1]));
                        } while (r->NextRow());
                Json rebuilt = Json::Array();
                for (Json const& c : crOld->Items())
                {
                    Json copy = c;
                    uint32_t const e = static_cast<uint32_t>(c.GetInt("entry", 0));
                    copy.Set("nameZh", crNamesZh.count(e) ? crNamesZh[e] : c.GetString("nameEn", ""));
                    copy.Set("lootId", static_cast<int64_t>(crLootIds.count(e) ? crLootIds[e] : 0));
                    rebuilt.Push(std::move(copy));
                }
                core.Set("nearbyCreatures", std::move(rebuilt));
            }

            // 6) 重点嫌疑任务诊断（最多 2 个，控制 SQL 成本）
            Json questDiags = Json::Array();
            for (uint32_t qid : res.relatedQuestIds)
                questDiags.Push(BuildQuestDiagnose(qid, pGuid, mapId, px, py, pz));
            core.Set("questDiagnostics", std::move(questDiags));

            // 7) 历史反馈与同位置同类反馈（指纹聚合）
            Json hist = Json::Array();
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `id`, `state`, `category`, `created_at` FROM `world_mcp_feedback` WHERE `char_guid` = " +
                    std::to_string(pGuid) + " ORDER BY `id` DESC LIMIT 5"))
                do
                {
                    Field* f = r->Fetch();
                    Json h = Json::Object();
                    h.Set("id", FieldI64(f[0]));
                    h.Set("state", FieldStr(f[1]));
                    h.Set("category", FieldStr(f[2]));
                    h.Set("createdAt", FieldI64(f[3]));
                    hist.Push(std::move(h));
                } while (r->NextRow());
            core.Set("historyForPlayer", std::move(hist));

            uint32_t targetKey = 0;
            if (category.rfind("quest", 0) == 0 && res.primaryQuestId)
                targetKey = res.primaryQuestId;
            else if (Json const* st = core.Find("selectedTarget"); st && st->IsObject() && st->GetInt("entry", 0) != 0)
                targetKey = static_cast<uint32_t>(st->GetInt("entry", 0));
            else if (Json const* gos = core.Find("nearbyGameObjects"); gos && !gos->Items().empty())
                targetKey = static_cast<uint32_t>(gos->Items().front().GetInt("entry", 0));

            std::string const gridX = std::to_string(static_cast<int>(std::lround(px / 50.0)));
            std::string const gridY = std::to_string(static_cast<int>(std::lround(py / 50.0)));
            std::string const fpInput = category + "|" + std::to_string(targetKey) + "|" + std::to_string(mapId) + "|" + gridX + "|" + gridY;
            res.fingerprint = Sha256Hex(fpInput).substr(0, 40);

            std::string const ctxHashInput = LowerAscii(cleanText) + "|" + std::to_string(targetKey);
            res.contextHash = Sha256Hex(ctxHashInput).substr(0, 40);

            Json related = Json::Array();
            if (QueryResult r = CharacterDatabase.Query(
                    "SELECT `id`, `char_guid`, `player_name` FROM `world_mcp_feedback` WHERE `fingerprint` = '" + res.fingerprint +
                    "' AND `state` NOT IN ('resolved', 'recorded', 'rejected', 'duplicate') ORDER BY `id` ASC LIMIT 5"))
                do
                {
                    Field* f = r->Fetch();
                    uint64_t const otherId = static_cast<uint64_t>(FieldI64(f[0]));
                    Json j = Json::Object();
                    j.Set("id", static_cast<int64_t>(otherId));
                    j.Set("charGuid", FieldI64(f[1]));
                    j.Set("playerName", FieldStr(f[2]));
                    related.Push(std::move(j));
                    if (res.canonicalId == 0)
                        res.canonicalId = otherId;
                } while (r->NextRow());
            core.Set("relatedOpenTickets", std::move(related));
            core.Set("fingerprint", res.fingerprint);
            core.Set("canonicalId", static_cast<int64_t>(res.canonicalId));
            core.Set("primaryQuestId", static_cast<int64_t>(res.primaryQuestId));

            std::string dump = core.Dump();
            if (dump.size() > 480 * 1024)
            {
                // 极端超大时缩减任务诊断详情再序列化
                core.Set("questDiagnostics", Json::Array());
                dump = core.Dump();
            }
            res.contextJson = std::move(dump);
            return res;
        }
    }
}
