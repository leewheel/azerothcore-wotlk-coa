/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "CoAWinterVeilGreench.h"
#include "AscensionClientSpellPatches.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CommandScript.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "DBCStores.h"
#include "GameEventMgr.h"
#include "GameTime.h"
#include "Log.h"
#include "StringFormat.h"
#include "Map.h"
#include "MapMgr.h"
#include "ObjectAccessor.h"
#include "Opcodes.h"
#include "Player.h"
#include "PlayerScript.h"
#include "WorldPacket.h"
#include <atomic>
#include <shared_mutex>
#include "TemporarySummon.h"
#include "WorldScript.h"
#include <cmath>
#include <mutex>

using namespace Acore::ChatCommands;
using namespace Greench;

namespace
{
constexpr uint8 SAY_WINTER_ARRIVAL = 0;
constexpr uint32 SCHEDULE_CHECK_MS = 10000;
constexpr std::time_t LATE_LANDING_SECONDS = 60;
constexpr uint32 PIN_CACHE_ID = 9426000;
constexpr uint32 PIN_FLAGS = 0x10;
constexpr uint32 PIN_CHECK_MS = 1000;

std::atomic<bool>& PinShown()
{
    static std::atomic<bool> shown{false};
    return shown;
}

std::string PinPayload(Settings const& settings, bool visible)
{
    if (!visible)
        return "{\"Apply\":false,\"ID\":\"winter-veil-greench\"}";
    uint32 const zone = sMapMgr->GetZoneId(PHASEMASK_NORMAL, WorldLocation(settings.arenaMap, settings.arenaX, settings.arenaY,
        settings.arenaZ));
    //By leewheel 20261215 地图标记名称与说明汉化（玩家可见；JSON 键名保持英文协议不变，与鸦巢同法）
    return Acore::StringFormat(
        "{{\"Apply\":true,\"ZoneId\":{},\"ID\":\"winter-veil-greench\",\"Name\":\"可憎的绿皮怪\","
        "\"Description\":\"冬幕节世界首领：先与冬幕节爸爸对话，再把绿皮怪从天上打下来。\","
        "\"X\":{:.4f},\"Y\":{:.4f},\"Z\":{:.4f},\"TextureId\":\"elementalstorm-boss-water\",\"Scale\":0.35,\"POIFlags\":{}}}",
        zone, settings.arenaX, settings.arenaY, settings.arenaZ, PIN_FLAGS);
}

void SendPin(Player* player, std::string const& payload)
{
    WorldPacket packet(SMSG_COA_AREA_POI_PAYLOAD, 4 + payload.size() + 1);
    packet << uint32(PIN_CACHE_ID);
    packet << payload;
    player->SendDirectMessage(&packet);
}

std::mutex& ShownPinMutex()
{
    static std::mutex mutex;
    return mutex;
}

std::string& ShownPinPayload()
{
    static std::string payload;
    return payload;
}

void BroadcastPin(bool visible)
{
    std::string const payload = PinPayload(LoadSettings(), visible);
    {
        std::lock_guard lock(ShownPinMutex());
        ShownPinPayload() = visible ? payload : std::string();
    }
    PinShown() = visible;
    std::shared_lock lock(*HashMapHolder<Player>::GetLock());
    for (auto const& [guid, player] : ObjectAccessor::GetPlayers())
        if (player->IsInWorld())
            SendPin(player, payload);
}

std::string WarningText(uint32 minutes)
{
    //By leewheel 20261215 全服预警公告汉化（上游原文 "Greatfather Winter's sleigh has been spotted over Winterspring! The Abominable Greench lands in {} minutes."）
    return Acore::StringFormat("冬幕节爸爸的雪橇在冬泉谷上空现身了！可憎的绿皮怪将在 {} 分钟后降临。",
        minutes);
}

void Announce(std::string const& text)
{
    ChatHandler(nullptr).SendWorldText("{}", text);
}

Creature* Land(Settings const& settings)
{
    if (FindActiveBoss())
        return nullptr;

    if (!sMapStore.LookupEntry(settings.arenaMap))
    {
        LOG_ERROR("scripts", "The Abominable Greench cannot land: map {} in CoA.WinterVeilGreench.Arena does not exist.", settings.arenaMap);
        return nullptr;
    }

    Map* map = sMapMgr->CreateBaseMap(settings.arenaMap);
    if (!map || map->Instanceable())
        return nullptr;

    if (!Acore::IsValidMapCoord(settings.arenaX, settings.arenaY, settings.arenaZ))
    {
        LOG_ERROR("scripts", "The Abominable Greench cannot land: CoA.WinterVeilGreench.Arena {} {} {} is outside the map.",
            settings.arenaX, settings.arenaY, settings.arenaZ);
        return nullptr;
    }

    if (!Acore::IsValidMapCoord(settings.winterX, settings.winterY, settings.winterZ, settings.winterO))
    {
        LOG_ERROR("scripts", "The Abominable Greench cannot land: CoA.WinterVeilGreench.GreatfatherWinter {} {} {} {} is outside the map.",
            settings.winterX, settings.winterY, settings.winterZ, settings.winterO);
        return nullptr;
    }

    map->LoadGrid(settings.arenaX, settings.arenaY);
    Position const pos(settings.arenaX, settings.arenaY, settings.arenaZ, settings.arenaO);
    TempSummon* boss = map->SummonCreature(NPC_GREENCH, pos);
    if (!boss)
        return nullptr;

    boss->setActive(true);
    float x = settings.winterX;
    float y = settings.winterY;
    float z = settings.winterZ;
    boss->UpdateGroundPositionZ(x, y, z);
    Creature* winter = boss->SummonCreature(NPC_GREATFATHER_WINTER, x, y, z, settings.winterO, TEMPSUMMON_MANUAL_DESPAWN);
    if (!winter)
    {
        LOG_ERROR("scripts", "The Abominable Greench did not land: Greatfather Winter could not be summoned.");
        boss->DespawnOrUnsummon();
        return nullptr;
    }
    if (winter->AI())
        winter->AI()->Talk(SAY_WINTER_ARRIVAL);

    //By leewheel 20261215 全服公告汉化（上游原文 "The Abominable Greench has landed in Winterspring!"）
    Announce("可憎的绿皮怪已经在冬泉谷降临了！");
    BroadcastPin(true);
    LOG_INFO("scripts", "The Abominable Greench landed at map {} ({}, {}, {}).", settings.arenaMap, settings.arenaX,
        settings.arenaY, settings.arenaZ);
    return boss;
}
}

Creature* Greench::FindActiveBoss()
{
    ActiveBoss const& active = Active();
    if (!active.guid)
        return nullptr;
    Map* map = sMapMgr->FindBaseNonInstanceMap(active.mapId);
    Creature* boss = map ? map->GetCreature(active.guid) : nullptr;
    return boss && boss->IsInWorld() && boss->IsAlive() ? boss : nullptr;
}

class winter_veil_greench_schedule : public WorldScript
{
public:
    winter_veil_greench_schedule() : WorldScript("winter_veil_greench_schedule") { }

    void OnUpdate(uint32 diff) override
    {
        _pinTimer += diff;
        if (_pinTimer >= PIN_CHECK_MS)
        {
            _pinTimer = 0;
            if (PinShown() && !FindActiveBoss())
                BroadcastPin(false);
        }

        _timer += diff;
        if (_timer < SCHEDULE_CHECK_MS)
            return;
        _timer = 0;

        Settings const settings = LoadSettings();
        std::time_t const now = std::time_t(GameTime::GetGameTime().count());
        bool const mayLand = CoAGreench::MayLandOnSchedule(settings.enabled,
            sGameEventMgr->IsActiveEvent(GAME_EVENT_WINTER_VEIL));
        if (_pendingSlot && _pendingInterval != settings.intervalHours)
            _pendingSlot = 0;
        if (_pendingSlot && now >= _pendingSlot)
        {
            bool const onTime = CoAGreench::InLandingWindow(now, _pendingSlot, LATE_LANDING_SECONDS);
            _landedSlot = _pendingSlot;
            _pendingSlot = 0;
            if (mayLand && onTime)
                Land(settings);
        }

        if (!mayLand)
        {
            _pendingSlot = 0;
            return;
        }

        std::time_t const currentSlot = CoAGreench::CurrentSlot(now, settings.intervalHours);
        if (currentSlot != _landedSlot && CoAGreench::InLandingWindow(now, currentSlot, LATE_LANDING_SECONDS))
        {
            _landedSlot = currentSlot;
            Land(settings);
        }

        std::time_t const slot = CoAGreench::NextSlot(now, settings.intervalHours);
        if (now >= CoAGreench::AnnounceTime(slot, settings.warningMinutes))
        {
            if (slot != _pendingSlot && slot != _landedSlot)
            {
                _pendingSlot = slot;
                _pendingInterval = settings.intervalHours;
            }
            if (slot != _announcedSlot && !FindActiveBoss())
            {
                _announcedSlot = slot;
                Announce(WarningText(uint32((slot - now + 59) / 60)));
            }
        }
    }

private:
    uint32 _timer = 0;
    uint32 _pinTimer = 0;
    std::time_t _announcedSlot = 0;
    std::time_t _pendingSlot = 0;
    uint32 _pendingInterval = 0;
    std::time_t _landedSlot = 0;
};

class winter_veil_greench_commands : public CommandScript
{
public:
    winter_veil_greench_commands() : CommandScript("winter_veil_greench_commands") { }

    ChatCommandTable GetCommands() const override
    {
        static ChatCommandTable tuneTable =
        {
            { "minplayers", HandleTuneMinPlayers, SEC_GAMEMASTER, Console::Yes },
            { "melee",      HandleTuneMelee,      SEC_GAMEMASTER, Console::Yes },
            { "respawn",    HandleTuneRespawn,    SEC_GAMEMASTER, Console::Yes },
            { "spells",     HandleTuneSpells,     SEC_GAMEMASTER, Console::Yes },
        };
        static ChatCommandTable greenchTable =
        {
            { "start",   HandleStart,   SEC_GAMEMASTER, Console::Yes },
            { "status",  HandleStatus,  SEC_GAMEMASTER, Console::Yes },
            { "despawn", HandleDespawn, SEC_GAMEMASTER, Console::Yes },
            { "tune",    tuneTable },
            { "swoop",   HandleSwoop,   SEC_GAMEMASTER, Console::Yes },
            { "crash",   HandleCrash,   SEC_GAMEMASTER, Console::Yes },
            { "pull",    HandlePull,    SEC_GAMEMASTER, Console::Yes },
            { "surrender", HandleSurrender, SEC_GAMEMASTER, Console::Yes },
        };
        static ChatCommandTable commandTable =
        {
            { "greench", greenchTable },
        };
        return commandTable;
    }

    //By leewheel 20261215 命令输出汉化（上游原文均为英文，占位符 {} 原样保留）
    static bool HandleStart(ChatHandler* handler)
    {
        if (FindActiveBoss())
        {
            handler->SendSysMessage("绿皮怪已经在冬泉谷了。");
            return true;
        }
        if (!Land(LoadSettings()))
        {
            handler->SendErrorMessage("绿皮怪未能降临。");
            return false;
        }
        handler->SendSysMessage("绿皮怪已经降临。");
        return true;
    }

    static bool HandleStatus(ChatHandler* handler)
    {
        Settings const settings = LoadSettings();
        std::time_t const now = std::time_t(GameTime::GetGameTime().count());
        std::time_t const slot = CoAGreench::NextSlot(now, settings.intervalHours);
        handler->PSendSysMessage("绿皮怪：{} | 冬幕节{} | 下次降临还有 {} 分钟 | 最少玩家数 {}。",
            settings.enabled ? "已启用" : "已停用",
            sGameEventMgr->IsActiveEvent(GAME_EVENT_WINTER_VEIL) ? "进行中" : "未开启",
            uint32((slot - now + 59) / 60), settings.minPlayers);
        if (Creature* boss = FindActiveBoss())
            handler->PSendSysMessage("当前绿皮怪：阶段 {}，生命 {}/{} ({:.1f}%)。", boss->AI()->GetData(DATA_PHASE),
                boss->GetHealth(), boss->GetMaxHealth(), boss->GetHealthPct());
        else
            handler->SendSysMessage("当前没有活跃的绿皮怪。");
        return true;
    }

    static bool HandleDespawn(ChatHandler* handler)
    {
        Creature* boss = FindActiveBoss();
        if (!boss)
        {
            handler->SendSysMessage("当前没有活跃的绿皮怪。");
            return true;
        }
        boss->AI()->DoAction(ACTION_DESPAWN);
        handler->SendSysMessage("绿皮怪已经离开。");
        return true;
    }

    static bool HandleTuneMinPlayers(ChatHandler* handler, uint32 minPlayers)
    {
        MinPlayersOverride() = minPlayers;
        handler->PSendSysMessage("绿皮怪最少玩家数：{}。", LoadSettings().minPlayers);
        return true;
    }

    static bool HandleTuneMelee(ChatHandler* handler, uint32 pct)
    {
        pct = CoAGreench::ClampTunePct(pct);
        MeleeDamagePct() = pct;
        handler->PSendSysMessage("绿皮怪近战伤害：{}%。", pct);
        return true;
    }

    static bool HandleTuneSpells(ChatHandler* handler, uint32 pct)
    {
        pct = CoAGreench::ClampTunePct(pct);
        SpellDamagePct() = pct;
        handler->PSendSysMessage("绿皮怪法术伤害：{}%。", pct);
        return true;
    }

    static bool HandleTuneRespawn(ChatHandler* handler, uint32 seconds)
    {
        ClearRespawnSecondsOverride() = seconds;
        handler->PSendSysMessage("绿皮怪消失后，场地周围的生物将在 {} 秒后刷新。",
            LoadSettings().clearRespawnSeconds);
        return true;
    }

    static bool HandleSwoop(ChatHandler* handler)
    {
        Creature* boss = FlyingBoss(handler);
        if (!boss)
            return false;
        boss->AI()->DoAction(ACTION_SWOOP_START);
        if (!boss->AI()->GetData(DATA_SWOOPING))
        {
            handler->SendErrorMessage("雪橇现在无法俯冲。");
            return false;
        }
        handler->SendSysMessage("雪橇俯冲下来了。");
        return true;
    }

    static bool HandlePull(ChatHandler* handler)
    {
        Creature* boss = FindActiveBoss();
        if (!boss || !boss->AI())
        {
            handler->SendErrorMessage("当前没有活跃的绿皮怪。");
            return false;
        }
        if (boss->AI()->GetData(DATA_PHASE) != PHASE_PATROL)
        {
            handler->SendErrorMessage("只有在战斗开始前绿皮怪绕场盘旋时才能拉怪。");
            return false;
        }
        boss->AI()->DoAction(ACTION_ALLOW_PULL);
        handler->SendSysMessage("现在可以拉绿皮怪了。");
        return true;
    }

    static bool HandleCrash(ChatHandler* handler)
    {
        Creature* boss = FlyingBoss(handler);
        if (!boss)
            return false;
        boss->AI()->DoAction(ACTION_FORCE_CRASH);
        handler->SendSysMessage("雪橇坠毁了。");
        return true;
    }

    static bool HandleSurrender(ChatHandler* handler)
    {
        Creature* boss = FindActiveBoss();
        uint32 const phase = boss && boss->AI() ? boss->AI()->GetData(DATA_PHASE) : PHASE_DONE;
        if (phase == PHASE_PATROL || phase == PHASE_DONE)
        {
            //By leewheel 20261215 合并上游后汉化玩家可见提示
            handler->SendErrorMessage("当前没有正在战斗中的绿皮怪。");
            //End By leewheel
            return false;
        }
        boss->AI()->DoAction(ACTION_FORCE_SURRENDER);
        //By leewheel 20261215 合并上游后汉化玩家可见提示
        handler->SendSysMessage("绿皮怪投降了。");
        //End By leewheel
        return true;
    }

private:
    static Creature* FlyingBoss(ChatHandler* handler)
    {
        Creature* boss = FindActiveBoss();
        if (!boss || !boss->AI() || boss->AI()->GetData(DATA_PHASE) != PHASE_SLEIGH)
        {
            handler->SendErrorMessage("绿皮怪现在不在空中。");
            return nullptr;
        }
        return boss;
    }
};

class winter_veil_greench_pin : public PlayerScript
{
public:
    winter_veil_greench_pin() : PlayerScript("winter_veil_greench_pin", { PLAYERHOOK_ON_LOGIN }) { }

    void OnPlayerLogin(Player* player) override
    {
        std::string payload;
        {
            std::lock_guard lock(ShownPinMutex());
            payload = ShownPinPayload();
        }
        if (!payload.empty())
            SendPin(player, payload);
    }
};

class winter_veil_greench_map_leave : public PlayerScript
{
public:
    winter_veil_greench_map_leave() : PlayerScript("winter_veil_greench_map_leave", { PLAYERHOOK_ON_MAP_CHANGED }) { }

    void OnPlayerMapChanged(Player* player) override
    {
        Creature* boss = FindActiveBoss();
        if (boss && boss->GetMapId() == player->GetMapId())
            return;
        for (uint32 spell : { SPELL_AVALANCHE, SPELL_GIFT_WRAP, SPELL_HEART_SHRINK, SPELL_COAL_DUST })
            player->RemoveAurasDueToSpell(spell);
    }
};

void AddSC_CoAWinterVeilGreench()
{
    for (uint32 item : { ITEM_CANDY_CANE_LASSO, ITEM_RETURNED_PRESENT, ITEM_LITTLE_GREENCH,
        ITEM_RED_CHRISTMAS_VESTMENTS, ITEM_GREEN_CHRISTMAS_VESTMENTS })
        Ascension::ClientItemPatches::Instance().Register(item);
    new winter_veil_greench_schedule();
    new winter_veil_greench_pin();
    new winter_veil_greench_map_leave();
    new winter_veil_greench_commands();
}
