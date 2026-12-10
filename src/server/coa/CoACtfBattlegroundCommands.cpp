#include "BattlegroundSeasonData.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CommandScript.h"
#include "CtfBattlegroundData.h"
#include "Player.h"
#include "PlayerScript.h"

using namespace Acore::ChatCommands;

namespace
{
    class CoACtfBattlegroundCommands final : public CommandScript
    {
    public:
        CoACtfBattlegroundCommands() : CommandScript("CoACtfBattlegroundCommands") { }

        ChatCommandTable GetCommands() const override
        {
            static ChatCommandTable ctfTable =
            {
                { "enable", HandleEnable, SEC_ADMINISTRATOR, Console::Yes },
                { "disable", HandleDisable, SEC_ADMINISTRATOR, Console::Yes },
                { "list", HandleList, SEC_ADMINISTRATOR, Console::Yes },
            };
            static ChatCommandTable commandTable =
            {
                { "ctfbattleground", ctfTable },
            };
            return commandTable;
        }

        static bool HandleEnable(ChatHandler* handler, uint32 battlemasterListId)
        {
            return SetEnabled(handler, battlemasterListId, true);
        }

        static bool HandleDisable(ChatHandler* handler, uint32 battlemasterListId)
        {
            return SetEnabled(handler, battlemasterListId, false);
        }

        static bool HandleList(ChatHandler* handler)
        {
            //By leewheel 2026年12月10日 GM 命令输出改中文
            for (Ctf::MapData const* data : Ctf::All())
                handler->PSendSysMessage("夺旗战场 {}（地图 {}）：{}{}", uint32(data->TypeId), data->MapId,
                    data->Enabled ? "已启用" : "已停用", data->InRandom ? "，已加入随机战场" : "");
            //End By leewheel
            return true;
        }

    private:
        static bool SetEnabled(ChatHandler* handler, uint32 battlemasterListId, bool enabled)
        {
            BattlegroundTypeId const typeId = BattlegroundTypeId(battlemasterListId);
            if (!Ctf::Find(typeId))
            {
                //By leewheel 2026年12月10日 GM 命令输出改中文
                handler->SendErrorMessage("{} 不是已加载的夺旗战场。", battlemasterListId);
                //End By leewheel
                return false;
            }

            Ctf::SetEnabled(typeId, enabled);
            //By leewheel 2026年12月10日 GM 命令输出改中文
            handler->PSendSysMessage("夺旗战场 {} 现已{}。", battlemasterListId,
                enabled ? "启用" : "停用");
            //End By leewheel
            return true;
        }
    };

    class CoACtfBattlegroundQueue final : public PlayerScript
    {
    public:
        CoACtfBattlegroundQueue()
            : PlayerScript("CoACtfBattlegroundQueue", {PLAYERHOOK_CAN_JOIN_IN_BATTLEGROUND_QUEUE}) { }

        bool OnPlayerCanJoinInBattlegroundQueue(Player*, ObjectGuid, BattlegroundTypeId bgTypeId, uint8,
            GroupJoinBattlegroundResult& err) override
        {
            if (!BattlegroundSeason::IsSeasonalRow(bgTypeId) && (!Ctf::Find(bgTypeId) || Ctf::IsEnabled(bgTypeId)))
                return true;

            err = ERR_BATTLEGROUND_NONE;
            return false;
        }
    };
}

void AddSC_CoACtfBattlegrounds()
{
    new CoACtfBattlegroundCommands();
    new CoACtfBattlegroundQueue();
}
