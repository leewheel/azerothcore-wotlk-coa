#include "BattlegroundMgr.h"
#include "BattlegroundSeasonData.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CommandScript.h"
#include "DatabaseEnv.h"
#include "GameEventMgr.h"
#include <string>
#include <vector>

using namespace Acore::ChatCommands;

namespace
{
    std::string TypeName(BattlegroundTypeId typeId)
    {
        Battleground* bg = sBattlegroundMgr->GetBattlegroundTemplate(typeId);
        return bg ? std::string(bg->GetName()) : std::to_string(uint32(typeId));
    }

    std::vector<BattlegroundSeason::Season> Matching(std::string const& which)
    {
        std::vector<BattlegroundSeason::Season> seasons;
        for (BattlegroundSeason::Season const& season : BattlegroundSeason::All())
            if (which == "all" || (which == "ab" && season.ReplacesTypeId == BATTLEGROUND_AB)
                || (which == "wsg" && season.ReplacesTypeId == BATTLEGROUND_WS)
                || which == std::to_string(uint32(season.TypeId)))
                seasons.push_back(season);

        return seasons;
    }

    class CoABattlegroundSeasonCommands final : public CommandScript
    {
    public:
        CoABattlegroundSeasonCommands() : CommandScript("CoABattlegroundSeasonCommands") { }

        ChatCommandTable GetCommands() const override
        {
            static ChatCommandTable randomTable =
            {
                { "on", HandleRandomOn, SEC_ADMINISTRATOR, Console::Yes },
                { "off", HandleRandomOff, SEC_ADMINISTRATOR, Console::Yes },
            };
            static ChatCommandTable seasonTable =
            {
                { "on", HandleOn, SEC_ADMINISTRATOR, Console::Yes },
                { "off", HandleOff, SEC_ADMINISTRATOR, Console::Yes },
                { "list", HandleList, SEC_ADMINISTRATOR, Console::Yes },
                { "random", randomTable },
            };
            static ChatCommandTable commandTable =
            {
                { "bgseason", seasonTable },
            };
            return commandTable;
        }

        static bool HandleOn(ChatHandler* handler, std::string which)
        {
            return Switch(handler, which, true);
        }

        static bool HandleOff(ChatHandler* handler, std::string which)
        {
            return Switch(handler, which, false);
        }

        static bool HandleRandomOn(ChatHandler* handler, std::string which)
        {
            return SwitchRandom(handler, which, true);
        }

        static bool HandleRandomOff(ChatHandler* handler, std::string which)
        {
            return SwitchRandom(handler, which, false);
        }

        static bool HandleList(ChatHandler* handler)
        {
            std::vector<BattlegroundSeason::Season> const seasons = BattlegroundSeason::All();
            if (seasons.empty())
            {
                handler->SendSysMessage("没有已加载的战场赛季。");
                return true;
            }

            //By leewheel 20261211 战场赛季 GM 命令输出中文化（玩家可见的战场名取自模板，已中文）
            for (BattlegroundSeason::Season const& season : seasons)
                handler->PSendSysMessage("{} ({}) -> {} ({})：{}，游戏事件 {} {}，全年随机：{}。",
                    TypeName(season.ReplacesTypeId), uint32(season.ReplacesTypeId), TypeName(season.TypeId),
                    uint32(season.TypeId), season.Enabled ? "开" : "关", season.GameEventId,
                    sGameEventMgr->IsActiveEvent(season.GameEventId) ? "进行中" : "未进行",
                    season.InRandom ? "开" : "关");
            //End By leewheel

            return true;
        }

    private:
        static bool Switch(ChatHandler* handler, std::string const& which, bool enabled)
        {
            std::vector<BattlegroundSeason::Season> const seasons = Matching(which);
            if (seasons.empty())
            {
                handler->SendErrorMessage("未知的战场赛季「{}」。可用 ab、wsg、all 或赛季类型编号。",
                    which);
                return false;
            }

            for (BattlegroundSeason::Season const& season : seasons)
            {
                BattlegroundSeason::SetEnabled(season.TypeId, enabled);
                WorldDatabase.DirectExecute("UPDATE `coa_battleground_season` SET `Enabled` = {} WHERE `TypeId` = {}",
                    enabled ? 1 : 0, uint32(season.TypeId));
                //By leewheel 20261211 命令回执中文化
                handler->PSendSysMessage("{} 队列将在下一局开始 {}，游戏事件 {} 进行期间生效。",
                    TypeName(season.ReplacesTypeId), enabled ? TypeName(season.TypeId) : "普通地图",
                    season.GameEventId);
                //End By leewheel
            }

            return true;
        }

        static bool SwitchRandom(ChatHandler* handler, std::string const& which, bool inRandom)
        {
            std::vector<BattlegroundSeason::Season> const seasons = Matching(which);
            if (seasons.empty())
            {
                handler->SendErrorMessage("未知的战场赛季「{}」。可用 ab、wsg、all 或赛季类型编号。",
                    which);
                return false;
            }

            for (BattlegroundSeason::Season const& season : seasons)
            {
                BattlegroundSeason::SetInRandom(season.TypeId, inRandom);
                WorldDatabase.DirectExecute("UPDATE `coa_battleground_season` SET `InRandom` = {} WHERE `TypeId` = {}",
                    inRandom ? 1 : 0, uint32(season.TypeId));
                //By leewheel 20261211 随机池回执中文化
                if (inRandom)
                    handler->PSendSysMessage("随机战场全年也会抽到 {}。", TypeName(season.TypeId));
                else
                    handler->PSendSysMessage("随机战场只在游戏事件 {} 进行期间抽到 {}。",
                        season.GameEventId, TypeName(season.TypeId));
                //End By leewheel
            }

            return true;
        }
    };
}

void AddSC_CoABattlegroundSeasonCommands()
{
    new CoABattlegroundSeasonCommands();
}
