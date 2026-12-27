/*
 * mod-asc-artifact / 物件入口（2026-12-14）
 *
 * 右键场景里的神器熔炉物件即可打开神器面板：
 *   服务端只回一条带 #ASCARTUI# 标记的 gossip，并用 AscArtifactMgr::Push 推一次状态；
 *   面板渲染仍由客户端 Lua 完成（3.3.5 没有原生神器面板控件）。
 *
 * 物件数据（已入库）：
 *   gameobject_template.entry = 900001, type = 2, displayId = 1081374, size = 3.0
 *   gameobject.guid = 900001, map = 1, X=1574.1307 Y=-4433.251 Z=6.190407
 *
 * 只接管 entry 900001，其它物件返回 false 走原逻辑。
 */

#include "ScriptMgr.h"
#include "GameObject.h"
#include "GossipDef.h"
#include "ScriptedGossip.h"   // GOSSIP_SENDER_MAIN 等发送者常量定义在这里
#include "Player.h"
#include "SharedDefines.h"
#include "Log.h"
#include "AscArtifactMgr.h"

namespace
{
    constexpr uint32 ARTIFACT_FORGE_ENTRY = 900001;
    constexpr uint32 GOSSIP_ACTION_OPEN   = 1;
}

class AscArtifactObjectScript : public GameObjectScript
{
public:
    AscArtifactObjectScript() : GameObjectScript("AscArtifactObjectScript") { }

    bool OnGossipHello(Player* player, GameObject* go) override
    {
        if (!player || !go || go->GetEntry() != ARTIFACT_FORGE_ENTRY)
            return false;

        player->PlayerTalkClass->ClearMenus();
        player->PlayerTalkClass->GetGossipMenu().AddMenuItem(
            -1, GOSSIP_ICON_CHAT, "#ASCARTUI# 打开神器面板",
            GOSSIP_SENDER_MAIN, GOSSIP_ACTION_OPEN, "", 0);
        player->PlayerTalkClass->SendGossipMenu(go->GetEntry(), go->GetGUID());

        // 推一次当前状态（客户端面板打开时就已有数据，不用再等第二轮）
        if (sAscArtifactMgr)
            sAscArtifactMgr->Push(player);

        return true;
    }

    bool OnGossipSelect(Player* player, GameObject* go, uint32 /*sender*/, uint32 action) override
    {
        if (!player || !go || go->GetEntry() != ARTIFACT_FORGE_ENTRY)
            return false;

        player->PlayerTalkClass->ClearMenus();
        if (action == GOSSIP_ACTION_OPEN)
            player->PlayerTalkClass->SendCloseGossip();

        return true;
    }
};

void AddSC_asc_artifact_object()
{
    new AscArtifactObjectScript();
}
