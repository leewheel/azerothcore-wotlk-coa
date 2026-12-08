/*
 * CoACursorTip —— 服务端光标信息下发模块
 *
 * 作用：客户端插件 idTip 在鼠标指向可交互对象（生物 / 玩家 / 有交互的 GameObject）时，
 *       通过 LANG_ADDON 私聊向本模块询问该对象「当前实际会使用的光标图标文件名」，
 *       本模块按客户端 CGWorldFrame::CursorTrackUnit / CursorTrackObject 的判定顺序算出结果回包，
 *       插件再显示在鼠标提示框内，便于排查光标图标丢失 / 错乱问题。
 *
 * 协议（全部走 LANG_ADDON 私聊，前缀 CoaCursor）：
 *   客户端 -> 服务端： CoaCursor \t Q \t <kind> \t <key>
 *     kind = U → key 是 UnitGUID("mouseover") 的十六进制串（如 0xF130001234000001）
 *     kind = G → key 是 GameObject 提示框第一行显示的名字（服务端按玩家附近同名 GO 反查）
 *                也允许直接给 0x 开头的 GUID 串（插件能拿到 GUID 时优先用）
 *   服务端 -> 客户端： CoaCursor \t R \t <kind> \t <entry> \t <guid> \t <name> \t <光标名> \t <mode> \t <依据> \t <额外>
 *     光标名   → 插件拼 Interface\Cursor\<光标名>.blp 显示
 *     mode     → BUILTIN（内置光标模式的图标） / CUSTOM（IconName 自定义光标）
 *     依据     → 判定依据的英文代码，插件负责翻成中文
 *     额外     → k=v;k=v 形式（npcflag / goType / lockId / iconName / far / displayId）
 */

//By leewheel 2026年12月8日

#include "CellImpl.h"
#include "Chat.h"
#include "Creature.h"
#include "DBCStores.h"
#include "GameObject.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Map.h"
#include "ObjectAccessor.h"
#include "ObjectGuid.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "QuestDef.h"
#include "ScriptMgr.h"
#include "Timer.h"
#include "UnitDefines.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <cstdio>
#include <cstring>
#include <list>
#include <map>
#include <mutex>
#include <string>

namespace
{
// 插件与本模块约定的 ADDON 前缀，长度不能超过 16 个字符
char const* const CursorTipPrefix = "CoaCursor";

// LANG_ADDON 单条消息的安全上限（客户端硬上限 255，留点余量）
size_t const CursorTipMaxMessage = 250;

// 插件查询节流：同一玩家两次查询最小间隔（毫秒）
uint32 const CursorTipMinIntervalMs = 80;

// 玩家附近反查 GameObject 的搜索半径（鼠标悬停的有效距离远小于这个值）
float const CursorTipSearchRange = 40.0f;

// 客户端内置光标模式的图标名（对应 Client 的 s_cursorNames[1..26]）
struct CursorModeName
{
    uint32 Mode;
    char const* Name;
};

CursorModeName const s_cursorModeTable[] =
{
    {  1, "Point" },
    {  2, "Cast" },
    {  3, "Buy" },
    {  4, "Attack" },
    {  5, "Interact" },
    {  6, "Speak" },
    {  7, "Inspect" },
    {  8, "Pickup" },
    {  9, "Taxi" },
    { 10, "Trainer" },
    { 11, "Mine" },
    { 12, "Skin" },
    { 13, "GatherHerbs" },
    { 14, "PickLock" },
    { 15, "Mail" },
    { 16, "LootAll" },
    { 17, "Repair" },
    { 18, "RepairNPC" },
    { 19, "Item" },
    { 20, "SkinHorde" },
    { 21, "SkinAlliance" },
    { 22, "Innkeeper" },
    { 23, "Quest" },
    { 24, "QuestRepeatable" },
    { 25, "QuestTurnIn" },
    { 26, "vehichleCursor" }
};

// 判定结果
struct CursorTipResult
{
    std::string Kind = "X";          // U 生物 / P 玩家 / G 物件 / X 未找到
    uint32 Entry = 0;
    std::string Guid;
    std::string Name;
    std::string CursorName = "Point";
    std::string Mode = "BUILTIN";
    std::string Reason = "NONE";
    std::string Extra;
};

// 查询节流表，PlayerScript 的钩子会在多个地图线程里跑，必须加锁
std::mutex g_throttleMutex;
std::map<ObjectGuid, uint32> g_lastRequestMs;

// 按 UTF-8 字符边界截断，避免把汉字切成半个导致客户端显示乱码
void TruncateUtf8(std::string& text, size_t maxBytes)
{
    if (text.size() <= maxBytes)
        return;

    size_t cut = maxBytes;
    while (cut > 0 && (static_cast<unsigned char>(text[cut]) & 0xC0) == 0x80)
        --cut;

    text.resize(cut);
}

// 拼装附加字段 k=v;k=v
void AppendExtra(std::string& extra, char const* key, std::string const& value)
{
    if (value.empty())
        return;

    if (!extra.empty())
        extra += ';';

    extra += key;
    extra += '=';
    extra += value;
}

void AppendExtraUInt(std::string& extra, char const* key, uint32 value)
{
    AppendExtra(extra, key, std::to_string(value));
}

void AppendExtraHex(std::string& extra, char const* key, uint32 value)
{
    char buffer[16];
    std::snprintf(buffer, sizeof(buffer), "0x%X", value);
    AppendExtra(extra, key, buffer);
}

// 客户端 CoA::Cursor::SetFromName 的变体改写：
// 光标文件名里含 "Directions" 且玩家开了高清光标尺寸时，
// 会把末尾 4 个字符（".blp"）去掉再拼上变体号，变成 Directions2 / Directions4。
// 变体号来自客户的「光标尺寸」设置：48/64/96 → 2，128 → 4，其余 → 0（不改写）。
// 服务端不知道玩家本地设置，所以两种情况都报出来，让老大自己对照。
bool IsDirectionCursor(std::string const& cursorName)
{
    return cursorName.find("Directions") != std::string::npos;
}

// 把 GUID 转成纯十六进制串（0x 前缀，16 位补零），给插件拼 key 用。
// 注意：绝对不能直接用 ObjectGuid::ToString()，那个返回的是
// "GUID Full: 0x... Type: ... Entry: ... Low: ..." 这种调试文本。
std::string GuidToHex(ObjectGuid guid)
{
    uint64 value = guid.GetRawValue();

    // 手工拼，不依赖 %llX 这种在不同编译器上宽度不一致的格式
    char buffer[20];
    buffer[0] = '0';
    buffer[1] = 'x';
    for (uint32 i = 0; i < 16; ++i)
    {
        uint32 nibble = uint32((value >> (60 - i * 4)) & 0x0F);
        buffer[2 + i] = char(nibble < 10 ? ('0' + nibble) : ('A' + nibble - 10));
    }
    buffer[18] = '\0';

    return std::string(buffer);
}

// 从客户端传来的十六进制 GUID 串反解，允许带 0x 前缀
ObjectGuid ParseGuidString(std::string const& text)
{
    std::string digits = text;
    if (digits.size() > 2 && digits[0] == '0' && (digits[1] == 'x' || digits[1] == 'X'))
        digits = digits.substr(2);

    if (digits.empty() || digits.size() > 16)
        return ObjectGuid::Empty;

    uint64 value = 0;
    for (char ch : digits)
    {
        uint32 nibble = 0;
        if (ch >= '0' && ch <= '9')
            nibble = uint32(ch - '0');
        else if (ch >= 'a' && ch <= 'f')
            nibble = uint32(ch - 'a') + 10;
        else if (ch >= 'A' && ch <= 'F')
            nibble = uint32(ch - 'A') + 10;
        else
            return ObjectGuid::Empty;

        value = (value << 4) | nibble;
    }

    return ObjectGuid(value);
}

// 判断某个 IconName 是不是客户端的内置光标模式（客户端 CursorGetModeFromName 是大小写不敏感比对）
bool IsBuiltinCursorName(std::string const& iconName)
{
    for (CursorModeName const& info : s_cursorModeTable)
    {
        if (iconName.size() != std::strlen(info.Name))
            continue;

        bool same = true;
        for (size_t i = 0; i < iconName.size(); ++i)
        {
            char left = iconName[i];
            char right = info.Name[i];
            if (left >= 'A' && left <= 'Z')
                left = char(left - 'A' + 'a');
            if (right >= 'A' && right <= 'Z')
                right = char(right - 'A' + 'a');

            if (left != right)
            {
                same = false;
                break;
            }
        }

        if (same)
            return true;
    }

    return false;
}

// 任务关系判定：对应客户端 CGObject_C::GetQuestGiverCursor 的意图（可接 → Quest，可交 → QuestTurnIn）
// 返回 true 表示命中任务光标
bool ResolveQuestCursor(Player* player, uint32 entry, bool isGameObject, std::string& cursorName, std::string& reason)
{
    bool hasAvailable = false;
    bool hasComplete = false;
    bool hasRepeatable = false;

    QuestRelationBounds relations = isGameObject
        ? sObjectMgr->GetGOQuestRelationBounds(entry)
        : sObjectMgr->GetCreatureQuestRelationBounds(entry);

    for (QuestRelations::const_iterator itr = relations.first; itr != relations.second; ++itr)
    {
        uint32 questId = itr->second;
        if (player->GetQuestStatus(questId) != QUEST_STATUS_NONE)
            continue;

        Quest const* quest = sObjectMgr->GetQuestTemplate(questId);
        if (!quest)
            continue;

        hasAvailable = true;
        if (quest->IsRepeatable())
            hasRepeatable = true;
    }

    QuestRelationBounds involved = isGameObject
        ? sObjectMgr->GetGOQuestInvolvedRelationBounds(entry)
        : sObjectMgr->GetCreatureQuestInvolvedRelationBounds(entry);

    for (QuestRelations::const_iterator itr = involved.first; itr != involved.second; ++itr)
    {
        uint32 questId = itr->second;
        QuestStatus status = player->GetQuestStatus(questId);
        if (status == QUEST_STATUS_COMPLETE)
        {
            hasComplete = true;
            break;
        }
    }

    if (hasComplete)
    {
        cursorName = "QuestTurnIn";
        reason = "QUEST_TURNIN";
        return true;
    }

    if (hasAvailable)
    {
        cursorName = hasRepeatable ? "QuestRepeatable" : "Quest";
        reason = hasRepeatable ? "QUEST_REPEAT" : "QUEST";
        return true;
    }

    return false;
}

// 生物 npcflag → 光标，顺序严格照客户端 CursorTrackUnit 的分支顺序
bool ResolveNpcFlagCursor(uint32 npcFlag, std::string& cursorName, std::string& reason)
{
    if (npcFlag & UNIT_NPC_FLAG_REPAIR)
    {
        cursorName = "RepairNPC";
        reason = "NPC_REPAIR";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_INNKEEPER)
    {
        cursorName = "Innkeeper";
        reason = "NPC_INNKEEPER";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_FLIGHTMASTER)
    {
        cursorName = "Taxi";
        reason = "NPC_TAXI";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_TRAINER)
    {
        cursorName = "Trainer";
        reason = "NPC_TRAINER";
        return true;
    }
    if (npcFlag & (UNIT_NPC_FLAG_SPIRITHEALER | UNIT_NPC_FLAG_SPIRITGUIDE))
    {
        cursorName = "Speak";
        reason = "NPC_SPIRIT";
        return true;
    }
    if (npcFlag & (UNIT_NPC_FLAG_BANKER | UNIT_NPC_FLAG_GUILD_BANKER))
    {
        cursorName = "Buy";
        reason = "NPC_BANK";
        return true;
    }
    if (npcFlag & (UNIT_NPC_FLAG_PETITIONER | UNIT_NPC_FLAG_TABARDDESIGNER | UNIT_NPC_FLAG_BATTLEMASTER))
    {
        cursorName = "Speak";
        reason = "NPC_BATTLEMASTER";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_AUCTIONEER)
    {
        cursorName = "Buy";
        reason = "NPC_AUCTION";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_STABLEMASTER)
    {
        cursorName = "Speak";
        reason = "NPC_STABLE";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_VENDOR)
    {
        cursorName = "Pickup";
        reason = "NPC_VENDOR";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_GOSSIP)
    {
        cursorName = "Speak";
        reason = "NPC_GOSSIP";
        return true;
    }
    if (npcFlag & UNIT_NPC_FLAG_SPELLCLICK)
    {
        cursorName = "vehichleCursor";
        reason = "NPC_VEHICLE";
        return true;
    }

    return false;
}

// 生物（含宠物 / 载具）：复刻客户端 CGWorldFrame::CursorTrackUnit + CGUnit_C::GetCursorOverride
void ResolveUnit(Player* player, ObjectGuid guid, CursorTipResult& result)
{
    result.Guid = GuidToHex(guid);

    if (guid.IsPlayer())
    {
        result.Kind = "P";
        result.Entry = guid.GetCounter();
        Player* target = ObjectAccessor::FindPlayer(guid);
        result.Name = target ? target->GetName() : "";
        result.CursorName = "Interact";
        result.Reason = "PLAYER";
        return;
    }

    if (!guid.IsCreatureOrVehicle())
    {
        // 查不到也必须给出有效的 Kind，插件才会显示「服务端未给出」；
        // 默认的 X 会让插件把整行静默丢掉，排查时分不清「没回包」和「查不到」。
        result.Kind = "U";
        result.Reason = "NOT_FOUND";
        return;
    }

    Creature* creature = player->GetMap() ? player->GetMap()->GetCreature(guid) : nullptr;
    CreatureTemplate const* info = creature ? creature->GetCreatureTemplate() : sObjectMgr->GetCreatureTemplate(guid.GetEntry());
    if (!info)
    {
        // 同上，保持 Kind 有效，别让提示框静默。
        result.Kind = "U";
        result.Reason = "NOT_FOUND";
        return;
    }

    result.Kind = "U";
    result.Entry = info->Entry;
    result.Name = creature ? creature->GetName() : info->Name;

    AppendExtraHex(result.Extra, "npcflag", info->npcflag);
    AppendExtra(result.Extra, "iconName", info->IconName);

    // 客户端超距判定原文（WorldFrame.cpp 677）：
    //     float reach = unit->m_unitFieldCombatreach + 4.0f;
    //     int32_t unable = reach * reach < distance;      // 注意 distance 是「平方」
    // 客户端那个 distance 来自 CGUnit_C::GetDistanceToPos，返回的是 dx*dx+dy*dy+dz*dz，
    // 而且不扣任何体积。服务端 GetDistance() 返回的是开过方的线性距离，还扣了双方体积，
    // 两者不能混着比 —— 之前写成 reach * reach < distance 是把平方和线性拿去比，
    // 单位不一致，结论会随距离乱跳。这里统一换成平方比较。
    uint32 unable = 0;
    if (creature)
    {
        float reach = creature->GetCombatReach() + 4.0f;
        float distance = player->GetDistance(creature);
        unable = (reach * reach < distance * distance) ? 1 : 0;

        AppendExtraUInt(result.Extra, "far", unable);
        AppendExtraUInt(result.Extra, "dist", uint32(distance));
        AppendExtraUInt(result.Extra, "reach", uint32(reach));
    }

    // 1. 任务光标优先（客户端 GetQuestGiverCursor 拿到的也是 CURSORMODE，
    //    超距时同样会被换成对应 Error 模式，即 Unable 前缀版本）
    if (ResolveQuestCursor(player, info->Entry, false, result.CursorName, result.Reason))
    {
        result.Mode = "BUILTIN";

        // 任务光标里唯一不能被加 Unable 的是 QuestTurnIn/QuestRepeatable 之外的情况，
        // 客户端一律用 *_ERROR_CURSOR，也就是 Unable 前缀，这里如实照做
        if (unable && result.CursorName != "Point")
            result.CursorName = "Unable" + result.CursorName;

        return;
    }

    // 2. creature_template.IconName 自定义光标
    if (!info->IconName.empty())
    {
        result.CursorName = info->IconName;
        result.Mode = IsBuiltinCursorName(info->IconName) ? "BUILTIN" : "CUSTOM";
        result.Reason = "ICON";

        // Directions 这类名字会被客户端按光标尺寸改写成 Directions2 / Directions4
        if (IsDirectionCursor(info->IconName))
            AppendExtra(result.Extra, "hdVariant", "Directions2/Directions4");

        // 客户端 GetCursorOverride 原文：unable 时把名字拼成 "Unable" + iconName 再查表，
        // 查不到就落到 NUM_CURSOR_MODES 走自定义路径，文件名照样带 Unable 前缀
        if (unable)
            result.CursorName = "Unable" + result.CursorName;

        return;
    }

    // 3. npcflag 分支（客户端每个分支都是 unable ? *_ERROR_CURSOR : *_CURSOR）
    if (ResolveNpcFlagCursor(info->npcflag, result.CursorName, result.Reason))
    {
        result.Mode = "BUILTIN";

        if (unable)
            result.CursorName = "Unable" + result.CursorName;

        return;
    }

    // 4. 什么都不命中就是普通指针
    result.CursorName = "Point";
    result.Mode = "BUILTIN";
    result.Reason = "NONE";
}

// 附近同名 GameObject 反查器：插件拿不到 GO 的 GUID，只能送提示框上的名字
class CursorTipGameObjectNameCheck
{
public:
    CursorTipGameObjectNameCheck(Player* player, std::string const& name)
        : _player(player), _name(name) { }

    bool operator()(GameObject* go) const
    {
        if (!go || !go->GetGOInfo())
            return false;

        // 客户端显示的名字是服务端按客户端语种下发过的，两种都要比
        if (go->GetName() == _name)
            return true;

        return go->GetNameForLocaleIdx(_player->GetSession()->GetSessionDbLocaleIndex()) == _name;
    }

private:
    Player* _player;
    std::string const& _name;
};

// 客户端 LockType 表里真实的 cursorName（取自客户端 patch-M.MPQ 的 DBFilesClient\LockType.dbc，
// 共 25 条，只有 7 条带 cursorName，其余都是空串）。
// 表头布局：id + name[16] + nameFlags + resourceName[16] + resourceNameFlags
//           + verb[16] + verbFlags + cursorName，共 53 列，已与服务端 DBC 结构逐字段核对。
struct LockTypeCursor
{
    uint32 LockTypeId;
    char const* CursorName;
};

LockTypeCursor const s_lockTypeCursorTable[] =
{
    {  1, "PickLock" },           // Pick          开锁
    {  2, "GatherHerbs" },        // Gather        采药
    {  3, "Mine" },               // Mine          挖矿
    { 19, "FishingCursor" },      // Fish          钓鱼
    { 22, "Cast" },               // Enchant       附魔（施法光标）
    { 23, "Skin" },               // Skin          剥皮
    { 24, "AxeCursor" },          // Cut           伐木
    { 25, "DemonRelicIcon" },     // Observe       恶魔遗物
};

// 按 Lock.dbc 的 Index[0] 反查 LockType 的 cursorName。
// 注意：Lock.dbc 的 Type[0] 只有 2 才表示「按 LockType 索引」，
// 把 lockId 解析成 LockType.dbc 的 id（客户端就是 lock->m_index[0] 这一跳）。
// 查不到或者不是技能锁时返回 0。
uint32 FindLockTypeId(uint32 lockId)
{
    LockEntry const* lock = sLockStore.LookupEntry(lockId);
    if (!lock)
        return 0;

    if (lock->Type[0] != LOCK_KEY_SKILL)
        return 0;

    return lock->Index[0];
}

// 客户端 LockType.dbc 里带 cursorName 的那几条。
// 1 是物品锁（Index[0] 是 itemId），服务端库里这类 lockId 很多，必须排除掉，
// 否则会把物品 ID 当成 LockType ID 去查，得到错误的结论。
char const* FindLockTypeCursor(uint32 lockId)
{
    uint32 lockTypeId = FindLockTypeId(lockId);
    if (!lockTypeId)
        return nullptr;

    for (LockTypeCursor const& info : s_lockTypeCursorTable)
        if (info.LockTypeId == lockTypeId)
            return info.CursorName;

    return nullptr;
}

// 物件光标：复刻客户端 CGGameObject_C::CanChangeCursor
//
// 客户端第一行就是这个判断：
//     if (!m_typeData->CanUse()) return NO_CURSOR;
// 也就是说很多类型的物件根本不会改光标（法术焦点、椅子、地图形物件、运输船……），
// 老大也说过「没有交互的 gameobject 可以不去管他」，所以这里必须先把这层门控做掉，
// 否则几万个 Generic / SpellFocus 都会被误报成 Interact。
//
// 各类型在客户端的 CanUse 结论（读自 CGGameObject_C_Type_*.cpp）：
//   恒 false：GENERIC(5)、SPELL_FOCUS(8)、MAP_OBJECT(14)、MO_TRANSPORT(15)、
//             DUEL_ARBITER(16)、SUMMONING_RITUAL(18)、CAPTURE_POINT(29)、
//             AURA_GENERATOR(30)、DUNGEON_DIFFICULTY(31)
//   WorldObj 基类恒 false：TRANSPORT(11)、DESTRUCTIBLE_BUILDING(33)、TRAPDOOR(35)
//   条件判断：CHAIR(7)、BARBER_CHAIR(32)、FISHINGNODE(17)、FISHINGHOLE(25)
//   恒 true（走 TypeBase）：门/按钮/宝箱/陷阱/任务npc/绑定点/文本/野餐/相机/邮箱/施法者/集合石/旗
//     = 0、1、2、3、4、6、9、10、12、13、19、22、23、24、26、34
bool GameObjectTypeCanChangeCursor(uint32 goType)
{
    switch (goType)
    {
        case GAMEOBJECT_TYPE_GENERIC:
        case GAMEOBJECT_TYPE_SPELL_FOCUS:
        case GAMEOBJECT_TYPE_MAP_OBJECT:
        case GAMEOBJECT_TYPE_MO_TRANSPORT:
        case GAMEOBJECT_TYPE_DUEL_ARBITER:
        case GAMEOBJECT_TYPE_SUMMONING_RITUAL:
        case GAMEOBJECT_TYPE_CAPTURE_POINT:
        case GAMEOBJECT_TYPE_AURA_GENERATOR:
        case GAMEOBJECT_TYPE_DUNGEON_DIFFICULTY:
        case GAMEOBJECT_TYPE_TRANSPORT:
        case GAMEOBJECT_TYPE_DESTRUCTIBLE_BUILDING:
        case GAMEOBJECT_TYPE_TRAPDOOR:
            return false;
        default:
            break;
    }

    // 这几个类型要坐下、钓鱼之类才算能用，但悬停时光标本来就是一个可交互提示，
    // 服务端没法知道玩家的站姿和钓鱼状态，统一按「会改光标」处理，避免漏报
    return true;
}

// 复刻客户端 CGGameObject_C_TypeBase::CanUse() 里服务端判得了的那几条。
//
// 客户端 CanUse() 返回 false 的后果非常特殊：CanChangeCursor() 会直接 return NO_CURSOR，
// 也就是「光标不动」，玩家看到的其实是默认指针（Point），不是 UnableInteract。
// 所以这一支必须单独走 Point，不能并进「不可用」里。
//
// 客户端原文条件（GameObject_C.cpp 3202 起）：
//   m_dynamicFlags & 0x4                        -> false
//   m_flags & 0x11（IN_USE | NOT_SELECTABLE）   -> false
//   m_modelFlags & 0x100000                     -> false（模型标记，服务端拿不到）
//   (m_flags & 0x4) && !(m_dynamicFlags & 0x1)  -> false（等条件，且没激活）
//   创建者专属（IsCreatorOnlyUse）且不是本人      -> false
//
// 服务端判不了的（m_modelFlags、创建者专属）不在这里下结论，交回正常分支，
// 宁可多报一次可交互，也不要把正常物件误判成无光标。
bool GameObjectCursorDisabled(GameObject* go)
{
    uint32 flags = go->GetUInt32Value(GAMEOBJECT_FLAGS);
    uint32 dynamicFlags = go->GetUInt32Value(GAMEOBJECT_DYNAMIC);

    // 正在使用中 / 不可选中：客户端直接不给交互光标
    if (flags & (GO_FLAG_IN_USE | GO_FLAG_NOT_SELECTABLE))
        return true;

    // 物件正被别的玩家占用
    if (dynamicFlags & GO_DYNFLAG_LO_NO_INTERACT)
        return true;

    // 要满足条件才可交互，而且条件还没激活。这一条服务端能判「没激活」这个客观状态，
    // 判不了条件本身，所以只在「没有激活标记」时才认。
    if ((flags & GO_FLAG_INTERACT_COND) && !(dynamicFlags & GO_DYNFLAG_LO_ACTIVATE))
        return true;

    return false;
}

// 复刻客户端 TypeBase::CanUseNow() 里服务端判得了的那几条，用来决定
// 「可用光标」还是「Unable 版光标」。客户端这条是 CanUseNow -> CheckRange，
// 判的是玩家实时状态 + 距离，服务端能拿到玩家状态，所以大部分能对齐。
//
// 判不了的不硬判：坐骑/变形/战斗中这些旗帜在服务端和客户端语义不完全一致，
// 一旦判错会把正常光标报成 Unable，反而误导排查。这里只判最硬的两条：
// 玩家已死亡、以及超出交互距离。
bool GameObjectUsableNow(Player* player, GameObject* go)
{
    if (!player->IsAlive())
        return false;

    // 距离：客户端 CheckRange 用的是 m_interactDistance，服务端有同语义的
    // GetInteractionDistance() + IsAtInteractDistance，直接复用，不要自己拍数值
    float range = go->GetInteractionDistance();
    if (range > 0.0f && !go->IsAtInteractDistance(*player, range))
        return false;

    return true;
}

// 按客户端两级判定合成最终光标名。
//
// 客户端 CGGameObject_C_TypeBase::CanChangeCursor() 的真身是这样的：
//
//   bool canUse = CanUseNow(...);               // 玩家实时状态 + 距离
//   if (lock 有 cursorName)
//       返回 (lockType->m_id == 1 || canUse) ? cursorName : "Unable" + cursorName;
//   return canUse ? Interact : UnableInteract;
//
// 注意 lockType->m_id == 1 是「开锁」类型，客户端对它恒不加 Unable 前缀，
// 也就是不管站多远都显示 PickLock。这一条必须复刻，否则挖矿/开锁的光标会报错。
void ApplyUnableIfNotUsable(Player* player, GameObject* go, uint32 lockTypeId, std::string& cursorName)
{
    if (lockTypeId == 1)
        return;

    if (GameObjectUsableNow(player, go))
        return;

    cursorName = "Unable" + cursorName;
}

// 物件光标：严格照客户端 CGGameObject_C::CanChangeCursor + TypeBase::CanChangeCursor 复刻
//
// 客户端真身（GameObject_C.cpp 2871 / 3939）：
//
//   CGGameObject_C::CanChangeCursor():
//       if (!m_typeData->CanUse())              return NO_CURSOR;      // 光标不动
//       if (没有 IconName)                      return m_typeData->CanChangeCursor();
//       有 IconName 时按 CanUseNow 加不加 Unable 前缀，再 CursorGetModeFromName
//
//   CGGameObject_C_TypeBase::CanChangeCursor():
//       canUse = CanUseNow(...)
//       有 lockType->cursorName 时：(lockType->m_id == 1 || canUse) ? 原名 : "Unable" 前缀
//       否则：canUse ? Interact : UnableInteract
//
// 所以顺序必须是：类型能否改光标 → 物件可用性（不能就 Point）→ IconName → 锁 → 交互兜底
void ResolveGameObjectByObject(Player* player, GameObject* go, CursorTipResult& result)
{
    GameObjectTemplate const* info = go->GetGOInfo();
    if (!info)
    {
        result.Reason = "NOT_FOUND";
        return;
    }

    result.Kind = "G";
    result.Entry = info->entry;
    result.Guid = GuidToHex(go->GetGUID());
    result.Name = go->GetNameForLocaleIdx(player->GetSession()->GetSessionDbLocaleIndex());

    uint32 lockId = info->GetLockId();
    AppendExtraUInt(result.Extra, "goType", info->type);
    AppendExtraUInt(result.Extra, "lockId", lockId);
    AppendExtra(result.Extra, "iconName", info->IconName);

    // 物件的距离信息也给出来，方便老大对照「明明很近却显示 Unable」这类问题。
    // 客户端物件这一支的距离判据是 m_interactDistance（走 TypeBase::CheckRange），
    // 服务端用同语义的 GetInteractionDistance() + IsAtInteractDistance 报出来，
    // far 直接复用 GameObjectUsableNow 的结论，保证和光标名一致，不出现两套算法打架。
    {
        float range = go->GetInteractionDistance();
        float distance = player->GetDistance(go);
        AppendExtraUInt(result.Extra, "dist", uint32(distance));
        AppendExtraUInt(result.Extra, "reach", uint32(range));
        AppendExtraUInt(result.Extra, "far",
            (range > 0.0f && !go->IsAtInteractDistance(*player, range)) ? 1 : 0);
    }

    // 0. 该类型压根不会改光标。客户端 CanUse() 恒 false 的类型直接 NO_CURSOR，
    //    玩家看到的是默认指针，这里如实报 Point。
    if (!GameObjectTypeCanChangeCursor(info->type))
    {
        result.CursorName = "Point";
        result.Mode = "BUILTIN";
        result.Reason = "GO_NO_INTERACT";
        return;
    }

    // 0.5 物件级 CanUse() 不通过 -> 客户端 NO_CURSOR，同样是默认指针。
    //     这一步必须放在 IconName 之前，否则会把「不可选中」的物件报成有光标。
    if (GameObjectCursorDisabled(go))
    {
        result.CursorName = "Point";
        result.Mode = "BUILTIN";
        result.Reason = "GO_CANNOT_USE";
        return;
    }

    // 1. gameobject_template.IconName 优先（客户端这一支会拼 Unable 前缀）
    if (!info->IconName.empty())
    {
        result.CursorName = info->IconName;
        result.Mode = IsBuiltinCursorName(info->IconName) ? "BUILTIN" : "CUSTOM";
        result.Reason = "GO_ICON";

        if (IsDirectionCursor(info->IconName))
            AppendExtra(result.Extra, "hdVariant", "Directions2/Directions4");

        // 客户端 CGGameObject_C::CanChangeCursor 的这一支：
        //     CanUseNow() ? iconName : "Unable" + iconName
        // 这里不能用 ApplyUnableIfNotUsable，因为它带的是锁的 m_id==1 特例，
        // 而这一支根本不看锁。
        if (!GameObjectUsableNow(player, go))
            result.CursorName = "Unable" + result.CursorName;

        return;
    }

    // 2. 有锁的物件：客户端读 Lock.dbc → LockType.dbc 的 cursorName
    //    （挖矿 / 采药 / 开锁 / 钓鱼 / 剥皮 / 伐木 / 附魔 就是这一支）
    if (lockId)
    {
        char const* lockCursor = FindLockTypeCursor(lockId);
        if (lockCursor)
        {
            result.CursorName = lockCursor;
            result.Mode = "BUILTIN";
            result.Reason = "GO_LOCKTYPE";
            AppendExtraUInt(result.Extra, "lockTypeId", FindLockTypeId(lockId));

            // 开锁（LockTypeId 1）客户端恒不加 Unable，其余按可用性加
            ApplyUnableIfNotUsable(player, go, FindLockTypeId(lockId), result.CursorName);
            return;
        }

        // LockType 里没写 cursorName 的锁，客户端回退到交互光标
        result.CursorName = "Interact";
        result.Mode = "BUILTIN";
        result.Reason = "GO_LOCK";
        ApplyUnableIfNotUsable(player, go, 0, result.CursorName);
        return;
    }

    // 3. 无锁就是普通交互光标
    result.CursorName = "Interact";
    result.Mode = "BUILTIN";
    result.Reason = "GO_INTERACT";
    ApplyUnableIfNotUsable(player, go, 0, result.CursorName);
}

bool ResolveGameObject(Player* player, std::string const& key, CursorTipResult& result)
{
    // 能直接给 GUID 最好
    if (key.size() > 2 && key[0] == '0' && (key[1] == 'x' || key[1] == 'X'))
    {
        ObjectGuid guid = ParseGuidString(key);
        GameObject* go = (guid && player->GetMap()) ? player->GetMap()->GetGameObject(guid) : nullptr;
        if (!go)
        {
            result.Reason = "NOT_FOUND";
            return false;
        }

        ResolveGameObjectByObject(player, go, result);
        return true;
    }

    // 只能给名字：在玩家附近找同名的，优先取最近的一个
    std::list<GameObject*> matches;
    CursorTipGameObjectNameCheck check(player, key);
    Acore::GameObjectListSearcher<CursorTipGameObjectNameCheck> searcher(player, matches, check);
    Cell::VisitObjects(player, searcher, CursorTipSearchRange);

    if (matches.empty())
    {
        result.Name = key;
        result.Reason = "NOT_FOUND";
        return false;
    }

    GameObject* nearest = nullptr;
    float bestDistance = 0.0f;
    for (GameObject* go : matches)
    {
        if (!go)
            continue;

        float distance = player->GetDistance(go);
        if (!nearest || distance < bestDistance)
        {
            nearest = go;
            bestDistance = distance;
        }
    }

    if (!nearest)
    {
        result.Name = key;
        result.Reason = "NOT_FOUND";
        return false;
    }

    ResolveGameObjectByObject(player, nearest, result);
    return true;
}

void SendCursorTipReply(Player* player, CursorTipResult const& result)
{
    std::string name = result.Name;
    TruncateUtf8(name, 60);

    std::string payload = std::string(CursorTipPrefix) + "\tR\t" + result.Kind + "\t" +
        std::to_string(result.Entry) + "\t" + result.Guid + "\t" + name + "\t" +
        result.CursorName + "\t" + result.Mode + "\t" + result.Reason + "\t" + result.Extra;

    TruncateUtf8(payload, CursorTipMaxMessage);

    // 排障用：和 chat_log 的 ADDON 私聊写同一个 logger，便于在 Chat.log 里
    // 一眼看出「请求到了没」「回包发了没」。上线后这条量很小（每次悬停一条）。
    LOG_INFO("chat.addon.whisper", "CoACursorTip 回包 {}: {}", player->GetName(), payload);

    WorldPacket packet;
    ChatHandler::BuildChatPacket(packet, CHAT_MSG_WHISPER, LANG_ADDON, player, player, payload);
    player->SendDirectMessage(&packet);
}

class CursorTipPlayerScript final : public PlayerScript
{
public:
    CursorTipPlayerScript() : PlayerScript("coa_cursor_tip_players",
        { PLAYERHOOK_CAN_PLAYER_USE_PRIVATE_CHAT, PLAYERHOOK_ON_LOGOUT }) { }

    bool OnPlayerCanUseChat(Player* player, uint32 type, uint32 language, std::string& message,
        Player* receiver) override
    {
        if (type != CHAT_MSG_WHISPER || language != LANG_ADDON || receiver != player)
            return true;

        if (!message.starts_with(std::string(CursorTipPrefix) + "\t"))
            return true;

        LOG_INFO("chat.addon.whisper", "CoACursorTip 请求 {}: {}", player->GetName(), message);

        // 节流：插件在提示框每次刷新都会问一次，别让它把服务端刷爆
        if (!AllowRequest(player->GetGUID()))
            return false;

        // 拆包：前缀 \t Q \t 类型 \t 键
        size_t firstTab = message.find('\t');
        size_t secondTab = message.find('\t', firstTab + 1);
        size_t thirdTab = message.find('\t', secondTab + 1);

        if (firstTab == std::string::npos || secondTab == std::string::npos || thirdTab == std::string::npos)
            return false;

        std::string const action = message.substr(firstTab + 1, secondTab - firstTab - 1);
        if (action != "Q")
            return false;

        std::string const kind = message.substr(secondTab + 1, thirdTab - secondTab - 1);
        std::string const key = message.substr(thirdTab + 1);

        CursorTipResult result;
        if (kind == "U")
        {
            ObjectGuid guid = ParseGuidString(key);
            if (guid)
                ResolveUnit(player, guid, result);
            else
                result.Reason = "NOT_FOUND";
        }
        else if (kind == "G")
        {
            ResolveGameObject(player, key, result);
        }
        else
        {
            result.Reason = "NOT_FOUND";
        }

        SendCursorTipReply(player, result);
        return false;
    }

    void OnPlayerLogout(Player* player) override
    {
        std::lock_guard<std::mutex> lock(g_throttleMutex);
        g_lastRequestMs.erase(player->GetGUID());
    }

private:
    bool AllowRequest(ObjectGuid const& guid)
    {
        uint32 now = getMSTime();

        std::lock_guard<std::mutex> lock(g_throttleMutex);
        auto itr = g_lastRequestMs.find(guid);
        if (itr != g_lastRequestMs.end() && now - itr->second < CursorTipMinIntervalMs)
            return false;

        g_lastRequestMs[guid] = now;
        return true;
    }
};
}

void AddSC_CoACursorTip()
{
    new CursorTipPlayerScript();
}

//End By leewheel
