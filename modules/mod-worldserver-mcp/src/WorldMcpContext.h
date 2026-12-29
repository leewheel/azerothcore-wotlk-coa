#ifndef WORLD_MCP_CONTEXT_H
#define WORLD_MCP_CONTEXT_H

#include "WorldMcpJson.h"

#include <cstdint>
#include <string>
#include <unordered_map>
#include <vector>

class Player;

//By leewheel 20261226 现场上下文快照采集（世界线程）与后台 SQL 富化接口
//End By leewheel
namespace WorldMcp
{
    namespace Context
    {
        std::string CleanChatText(std::string const& raw);
        std::string ClassifyCategory(std::string const& text, bool selectedIsGo);

        // 只能在世界线程调用：纯内存采集，绝不执行 SQL
        Json BuildWorldSnapshot(Player* player, std::string const& rawText, std::string const& cleanText, std::string const& category);

        // 只能在世界线程调用：采集指定地图/坐标（或 spawnGuid）的现场位置与高度证据（纯内存）
        Json BuildPlacementAtOnWorldThread(uint32_t mapId, uint32_t instanceId, float x, float y, float z,
            float radius, uint64_t spawnGuid, bool& mapLoaded, bool& targetFoundOnline);

        struct EnrichResult
        {
            std::string contextJson;
            std::string contextHash;
            std::string fingerprint;
            uint32_t primaryQuestId = 0;
            uint64_t canonicalId = 0;
            std::vector<uint32_t> relatedQuestIds;
        };

        // 只能在后台 worker 线程调用：补中文名、任务掉落链、世界铸造领取记录等 SQL 富化
        EnrichResult EnrichSnapshot(Json core);

        // 供 MCP 诊断工具与快照富化复用：任务完整掉落链与进度诊断（纯 SQL + 只读模板，非世界线程调用）
        Json BuildQuestDiagnose(uint32_t questId, uint32_t charGuid, uint32_t mapId = 0, float px = 0.0f, float py = 0.0f, float pz = 0.0f);

        // 共享工具：批量查询 zhCN 名称（kind: 0=quest.ID->Title, 1=item.ID->Name, 2=gameobject.entry->name, 3=creature.entry->Name）
        std::unordered_map<uint32_t, std::string> LoadZhNames(uint32_t kind, std::vector<uint32_t> const& ids);
        std::string EscapeSqlStr(std::string const& s);
        // 反查某个物品的全部掉落来源（生物、物件、容器物品、reference_loot_template 递归展开）
        Json FindLootSourcesForItem(uint32_t itemId, uint32_t mapId, float px, float py, float pz);
    }
}

#endif
