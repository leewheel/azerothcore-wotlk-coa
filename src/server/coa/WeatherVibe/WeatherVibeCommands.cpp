#include "WeatherVibe/WeatherVibeCore.h"

#include "Chat.h"
#include "ChatCommand.h"
#include "Config.h"
#include "Player.h"
#include "ScriptMgr.h"

#include <iomanip>
#include <sstream>

using Acore::ChatCommands::ChatCommandTable;
using Acore::ChatCommands::Console;

// ============================================================
// Helper – runtime permission gate.
// WeatherVibeCommand = 0  -> GM only (default)
// WeatherVibeCommand = 1  -> everyone
// Returns true if the caller is allowed to use commands.
// ============================================================
static bool HasWvibePermission(ChatHandler* handler)
{
    if (sConfigMgr->GetOption<int32>("WeatherVibeCommand", 0) == 1)
        return true;

    Player* player = handler->GetPlayer();
    if (!player)
        return true; // console always allowed

    if (player->GetSession()->GetSecurity() < SEC_GAMEMASTER)
    {
        handler->SendSysMessage("|cff00ff00WeatherVibe:|r 本命令仅限管理员使用。");
        return false;
    }

    return true;
}

// ============================================================
// CommandScript class
// Each handler owns its validation, feedback and dispatch.
// Core provides: AssertEnabled, PushWeatherPercent, ReloadConfig,
//                GetLastApplied, GetCurrentDayPart, GetCurrentSeason,
//                and the static name helpers.
// ============================================================
class WeatherVibe_CommandScript : public CommandScript
{
public:
    WeatherVibe_CommandScript() : CommandScript("WeatherVibe_CommandScript") {}

    // ----------------------------------------------------------
    // .wvibe set <zoneId> <state:uint> <percentage:0..100>
    // ----------------------------------------------------------
    static bool HandleWvibeSet(ChatHandler* handler, uint32 zoneId, uint32 stateVal, float percentage)
    {
        if (!HasWvibePermission(handler))
            return false;

        if (!sWeatherVibeCore.IsEnabled())
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 模块已在配置中关闭。");
            return false;
        }

        if (!WeatherVibeCore::IsValidWeatherState(stateVal))
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 天气类型无效，用 .wvibe help 查看可用类型。");
            return false;
        }

        bool ok = sWeatherVibeCore.PushWeatherPercent(zoneId, static_cast<WeatherState>(stateVal), percentage);
        if (!ok)
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 推送天气失败（区域不存在或该区域没有玩家）。");
        }

        return ok;
    }

    // ----------------------------------------------------------
    // .wvibe setRaw <zoneId> <state:uint> <raw:0..1>
    // ----------------------------------------------------------
    static bool HandleWvibeSetRaw(ChatHandler* handler, uint32 zoneId, uint32 stateVal, float rawGrade)
    {
        if (!HasWvibePermission(handler))
            return false;

        if (!sWeatherVibeCore.IsEnabled())
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 模块已在配置中关闭。");
            return false;
        }

        if (!WeatherVibeCore::IsValidWeatherState(stateVal))
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 天气类型无效，用 .wvibe help 查看可用类型。");
            return false;
        }

        bool ok = sWeatherVibeCore.PushWeatherDebug(zoneId, static_cast<WeatherState>(stateVal), rawGrade);
        if (!ok)
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 推送天气失败（区域不存在或该区域没有玩家）。");
        }

        return ok;
    }

    // ----------------------------------------------------------
    // .wvibe show
    // ----------------------------------------------------------
    static bool HandleWvibeShow(ChatHandler* handler)
    {
        if (!HasWvibePermission(handler))
            return false;

        if (!sWeatherVibeCore.IsEnabled())
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 模块已在配置中关闭。");
            return false;
        }

        auto const& lastApplied = sWeatherVibeCore.GetLastApplied();

        if (lastApplied.empty())
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 还没有推送过天气，请先使用 .wvibe set 或 setRaw。");
            return true;
        }

        DayPart dp = sWeatherVibeCore.GetCurrentDayPart();
        Season  s = sWeatherVibeCore.GetCurrentSeason();

        std::ostringstream oss;
        oss << "|cff00ff00WeatherVibe:|r 当前 | 季节=" << WeatherVibeCore::SeasonName(s)
            << " | 时段=" << WeatherVibeCore::DayPartName(dp) << "\n";

        for (auto const& kv : lastApplied)
        {
            LastApplied const& la = kv.second;
            oss << "区域 " << kv.first
                << " -> 状态=" << WeatherVibeCore::WeatherStateName(la.state)
                << " 强度=" << std::fixed << std::setprecision(2) << la.grade
                << "\n";
        }

        handler->SendSysMessage(oss.str().c_str());
        return true;
    }

    // ----------------------------------------------------------
    // .wvibe where
    // ----------------------------------------------------------
    static bool HandleWvibeWhere(ChatHandler* handler)
    {
        if (!HasWvibePermission(handler))
            return false;

        Player* player = handler->GetPlayer();
        if (!player)
        {
            handler->SendSysMessage("|cff00ff00WeatherVibe:|r 没有找到玩家（请在游戏内使用）。");
            return false;
        }

        std::ostringstream oss;
        oss << "|cff00ff00WeatherVibe:|r 当前位置 | 区域ID=" << player->GetZoneId();
        handler->SendSysMessage(oss.str().c_str());
        return true;
    }

    // ----------------------------------------------------------
    // .wvibe help
    // ----------------------------------------------------------
    static bool HandleWvibeHelp(ChatHandler* handler)
    {
        if (!HasWvibePermission(handler))
            return false;

        handler->SendSysMessage("|cff00ff00WeatherVibe:|r 可用命令：");
        handler->SendSysMessage("  .wvibe set [区域ID] [天气类型] [强度百分比:0..100]");
        handler->SendSysMessage("  .wvibe setRaw [区域ID] [天气类型] [原始强度:0..1]");
        handler->SendSysMessage("  .wvibe where（显示当前所在区域ID）");
        handler->SendSysMessage("  .wvibe show（查看各区域当前天气）");
        handler->SendSysMessage("|cff00ff00WeatherVibe:|r 天气类型：");
        handler->SendSysMessage("0 晴朗 | 1 雾 | 3 小雨 | 4 中雨 | 5 大雨");
        handler->SendSysMessage("6 小雪 | 7 中雪 | 8 大雪");
        handler->SendSysMessage("22 弱沙尘 | 41 中等沙尘 | 42 强沙尘 | 86 雷暴");
        return true;
    }

    // ----------------------------------------------------------
    // Command table – registered at SEC_PLAYER so everyone can
    // attempt the command; actual permission is checked at
    // runtime via HasWvibePermission() in each handler.
    // ----------------------------------------------------------
    ChatCommandTable GetCommands() const override
    {
        static ChatCommandTable wvibeTable =
        {
            { "set",    HandleWvibeSet,    SEC_PLAYER, Console::Yes },
            { "setRaw", HandleWvibeSetRaw, SEC_PLAYER, Console::Yes },
            { "show",   HandleWvibeShow,   SEC_PLAYER, Console::Yes },
            { "where",  HandleWvibeWhere,  SEC_PLAYER, Console::Yes },
            { "help",   HandleWvibeHelp,   SEC_PLAYER, Console::Yes },
        };
        static ChatCommandTable root =
        {
            { "wvibe", wvibeTable }
        };
        return root;
    }
};

// ============================================================
// Registration — called from Addmod_weather_vibeScripts()
// ============================================================
void RegisterWeatherVibeCommands()
{
    new WeatherVibe_CommandScript();
}
