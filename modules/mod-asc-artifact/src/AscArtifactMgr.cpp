#include "AscArtifactMgr.h"
#include <mutex>

#include "AscensionSpecialization.h"
#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "CellImpl.h"
#include "DatabaseEnv.h"
#include "DBCStores.h"
#include "GridNotifiersImpl.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Timer.h"
#include "Random.h"
#include "SharedDefines.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellMgr.h"
#include "WorldSession.h"

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <list>
#include <sstream>

namespace
{
    // 载体法术：前 5 条沿用服务端 Spell.dbc 里已有的行（用户已重排 id），
    // 其余为新词条在 DBC 里新建的常驻光环，编号连续排在 18000006 之后。
    //   18000001  SPELLMOD_COOLDOWN        PCT
    //   18000002  SPELLMOD_RADIUS          PCT
    //   18000003  SPELLMOD_JUMP_TARGETS    FLAT（在 effect 1 上）
    //   18000004  aura 138  近战攻速
    //   18000005  aura 140  远程攻速
    //   18000006  aura  79  所有伤害 +%      (MiscValue 127)
    //   18000007  aura  87  受到伤害 -%      (MiscValue 127，填负值)
    //   18000008  aura 108  SPELLMOD_CASTING_TIME  PCT（负值 = 变快；原 aura 216 只对 MAGIC 技能生效）
    //   18000009  aura 166  近战攻击强度 +%
    //   18000010  aura 167  远程攻击强度 +%
    //   18000011  aura 101  护甲 +%          (MiscValue 1 物理)
    //   18000012  aura 123  法术穿透 +
    //   18000013  aura 290  百分比暴击 +%    (MOD_CRIT_PCT，旧「九合一评级」行已改作此用)
    //   18000014  aura  24  每 10 秒能量 +    (已停用：对应词条已删除，行保留不挂)
    //   18000015  aura  24  每 10 秒怒气 +    (已停用，同上)
    //   18000016  aura  24  每 10 秒符文能量 +(已停用，同上)
    //   18000017  aura 189  命中等级 +       (MiscValue 224 = 物理/远程/法术命中)
    //   18000018  aura 189  暴击率 +         (MiscValue 1792 = 三系暴击；词条已改用 18000013，行保留备用)
    //   18000019  aura 189  防御 +           (MiscValue 2)
    //   18000020  aura 189  躲闪 +           (MiscValue 4)
    //   18000021  aura 189  招架 +           (MiscValue 8)
    //   18000022  aura 189  格挡 +           (MiscValue 16)
    //   18000023  aura 189  韧性 +           (MiscValue 114688 = CRIT_TAKEN 三系)
    //   18000024  aura 189  精准 +           (MiscValue 8388608)
    //   18000025  aura 189  护甲穿透 +        (MiscValue 16777216)
    //   18000026  aura 189  法术急速等级 +     (MiscValue 524288)
    constexpr uint32 CARRIER_COOLDOWN     = 18000001;
    constexpr uint32 CARRIER_RADIUS       = 18000002;
    constexpr uint32 CARRIER_TARGETS      = 18000003;
    constexpr uint32 CARRIER_MELEE_HASTE  = 18000004;
    constexpr uint32 CARRIER_RANGED_HASTE = 18000005;
    constexpr uint32 CARRIER_DMG_DONE     = 18000006;   // aura 79  所有伤害 %
    constexpr uint32 CARRIER_DMG_TAKEN    = 18000007;   // aura 87  受到伤害 %（负值）
    constexpr uint32 CARRIER_CAST_SPEED   = 18000008;   // aura 108 SPELLMOD_CASTING_TIME（负值）
    constexpr uint32 CARRIER_MELEE_AP     = 18000009;   // aura 166 近战攻强 %
    constexpr uint32 CARRIER_RANGED_AP    = 18000010;   // aura 167 远程攻强 %
    constexpr uint32 CARRIER_ARMOR_PCT    = 18000011;   // aura 101 护甲 %
    constexpr uint32 CARRIER_SPELL_PEN    = 18000012;   // aura 123 法术穿透（负值）
    //   18000006 所有伤害%  18000007 受到伤害%  18000008 施法速度  18000009 近战攻强%
    //   18000010 远程攻强%  18000011 护甲%      18000012 法术穿透
    constexpr uint32 CARRIER_RATING_HIT        = 18000017;
    constexpr uint32 CARRIER_CRIT_PCT          = 18000013;   // aura 290 百分比暴击（近战/远程/法术通用）
    constexpr uint32 CARRIER_RATING_CRIT       = 18000018;   // aura 189 暴击等级（词条已改用 18000013）
    constexpr uint32 CARRIER_RATING_DEFENSE    = 18000019;
    constexpr uint32 CARRIER_RATING_DODGE      = 18000020;
    constexpr uint32 CARRIER_RATING_PARRY      = 18000021;
    constexpr uint32 CARRIER_RATING_BLOCK      = 18000022;
    constexpr uint32 CARRIER_RATING_RESILIENCE = 18000023;
    constexpr uint32 CARRIER_RATING_EXPERTISE  = 18000024;
    constexpr uint32 CARRIER_RATING_ARP        = 18000025;
    constexpr uint32 CARRIER_RATING_SPELL_HASTE= 18000026;

    // 词条注册表：下标 = 词条编号（0..23），与客户端 Asc.AFFIX 顺序一致。
    // 空表 = 纯 C++ 词条（技能目标 / 攻击回血 / 每 10 秒回法力上限）。
    // 每条词条都是 0..5 级，数值 = 等级 × PerLevel + Base。冷却 / 受伤 / 法术穿透要填负数。
    std::vector<AscCarrier> const& CarriersFor(uint8 affix)
    {
        static std::vector<AscCarrier> const table[ASC_AFFIX_COUNT] =
        {
            // 0  技能目标 +1/级：纯 C++，见 asc_artifact_scripts.cpp 的 OnSpellBeforeEffects
            //    单体敌方技能在效果结算前补 rank 个额外目标，半径 = 技能射程（含群攻范围词条）
            //    不再用 18000003 的 JUMP_TARGETS：那条要到 2 级才多 1 个目标，而且拾取半径按 10×N 码膨胀
            { },
            // 1  攻击回血 +2%/级：纯 C++，见 DealDamageHook（LeechPercent）
            { },
            // 2  所有伤害 +50%/级（5 级 +250%）
            { { CARRIER_DMG_DONE, EFFECT_0, 50 } },
            // 3  受到伤害 -10%/级（5 级 -50%）
            { { CARRIER_DMG_TAKEN, EFFECT_0, -10 } },
            // 4  近战攻击速度 +10%/级
            { { CARRIER_MELEE_HASTE, EFFECT_0, 10 } },
            // 5  远程攻击速度 +10%/级
            { { CARRIER_RANGED_HASTE, EFFECT_0, 10 } },
            // 6  法术施法速度 -10%/级（SPELLMOD_CASTING_TIME，5 级 -50%）：
            //    负值才是变快；核心在 Unit::ModSpellCastTime 里于 DmgClass 分叉之前结算，
            //    所以近战 / 远程 / 无类型技能也一起缩读条（aura 216 只在 MAGIC 技能上生效）
            { { CARRIER_CAST_SPEED, EFFECT_0, -10 } },
            // 7  冷却时间 -10%/级（SPELLMOD_COOLDOWN，5 级 -50%）
            { { CARRIER_COOLDOWN, EFFECT_0, -10 } },
            // 8  群攻技能范围 +10%/级（SPELLMOD_RADIUS）
            { { CARRIER_RADIUS, EFFECT_0, 10 } },
            // 9  近战攻击强度 +10%/级
            { { CARRIER_MELEE_AP, EFFECT_0, 10 } },
            // 10 远程攻击强度 +10%/级
            { { CARRIER_RANGED_AP, EFFECT_0, 10 } },
            // 11 法术急速等级 +10 点/级（rating，满 5 级 +50 点）
            { { CARRIER_RATING_SPELL_HASTE, EFFECT_0, 10 } },
            // 12 命中等级 +10 点/级
            { { CARRIER_RATING_HIT, EFFECT_0, 10 } },
            // 13 护甲 +10%/级（aura 101 / misc 1 物理）
            { { CARRIER_ARMOR_PCT, EFFECT_0, 10 } },
            // 14 防御 +10 点/级
            { { CARRIER_RATING_DEFENSE, EFFECT_0, 10 } },
            // 15 躲闪 +10 点/级
            { { CARRIER_RATING_DODGE, EFFECT_0, 10 } },
            // 16 招架 +10 点/级
            { { CARRIER_RATING_PARRY, EFFECT_0, 10 } },
            // 17 格挡 +10 点/级
            { { CARRIER_RATING_BLOCK, EFFECT_0, 10 } },
            // 18 韧性 +10 点/级
            { { CARRIER_RATING_RESILIENCE, EFFECT_0, 10 } },
            // 19 精准 +10 点/级
            { { CARRIER_RATING_EXPERTISE, EFFECT_0, 10 } },
            // 20 暴击率 +10%/级（5 级 +50%）：aura 290 MOD_CRIT_PCT，真百分比，不是评级
            { { CARRIER_CRIT_PCT, EFFECT_0, 10 } },
            // 21 护甲穿透 +10 点/级
            { { CARRIER_RATING_ARP, EFFECT_0, 10 } },
            // 22 法术穿透 +10 点/级（aura 123 的数值是减目标抗性，必须填负）
            { { CARRIER_SPELL_PEN, EFFECT_0, -10 } },
            // 23 每 10 秒恢复法力上限 2%/级：纯 C++（aura 24 只给固定值，给不了上限百分比）
            { }
        };
        return affix < ASC_AFFIX_COUNT ? table[affix] : table[0];
    }

    char const* const g_AffixNames[ASC_AFFIX_COUNT] =
    {
        "技能目标",        "攻击回血",      "所有伤害",        "受到伤害",
        "近战攻击速度",    "远程攻击速度",  "法术施法速度",    "冷却时间",
        "群攻技能范围",    "近战攻击强度",  "远程攻击强度",    "法术急速等级",
        "命中等级",        "护甲",          "防御",            "躲闪",
        "招架",            "格挡",          "韧性",            "精准",
        "暴击率",          "护甲穿透",      "法术穿透",        "每10秒法力上限%"
    };


    std::string JoinRanks(uint8 const* ranks, uint8 count)
    {
        std::string out;
        for (uint8 i = 0; i < count; ++i)
        {
            if (i)
                out += ',';
            out += std::to_string(uint32(ranks[i]));
        }
        return out;
    }

    /*
     * 词条 3「受到伤害 -%」分档：同一个词条，按 (护甲类型 × 角色) 给不同的满级值。
     *
     *   行 = 护甲：0 布甲 / 1 皮甲 / 2 锁甲 / 3 板甲
     *   列 = 角色：0 输出 / 1 支援 / 2 治疗 / 3 坦克
     *
     * 表里是「5 级（满级）」的百分比，每级 = 满级 / 5（16 个数都能被 5 整除，刚好是整数）：
     *   布甲 -35 / -30 / -30 / -25      皮甲 -30 / -25 / -25 / -20
     *   锁甲 -25 / -20 / -20 / -15      板甲 -20 / -15 / -15 / -10
     * 以后调数值只动这一张表；CarriersFor 里那条 -10 只是没分档时的兜底。
     */
    uint8 const kDrMax[4][4] =
    {
        { 35, 30, 30, 25 },   // 布甲
        { 30, 25, 25, 20 },   // 皮甲
        { 25, 20, 20, 15 },   // 锁甲
        { 20, 15, 15, 10 }    // 板甲
    };

    /*
     * 护甲类型：直接看身上穿的护甲件（ItemTemplate::SubClass 的装甲子类）
     *   1 布 / 2 皮 / 3 锁 / 4 板 -> 0 / 1 / 2 / 3
     * 取"穿过最高的那一件"：板甲职业留一件布甲护腕也不会被整成布甲。
     * 一件护甲都没穿就按布甲（0）算。
     */
    uint8 ArmorTypeOf(Player* player)
    {
        static EquipmentSlots const kSlots[] =
        {
            EQUIPMENT_SLOT_HEAD, EQUIPMENT_SLOT_SHOULDERS, EQUIPMENT_SLOT_CHEST,
            EQUIPMENT_SLOT_WAIST, EQUIPMENT_SLOT_LEGS, EQUIPMENT_SLOT_FEET,
            EQUIPMENT_SLOT_WRISTS, EQUIPMENT_SLOT_HANDS
        };

        uint8 best = 0;
        for (EquipmentSlots slot : kSlots)
        {
            if (Item const* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot))
                if (ItemTemplate const* proto = item->GetTemplate())
                    if (proto->Class == ITEM_CLASS_ARMOR && proto->SubClass >= 1 && proto->SubClass <= 4)
                        best = std::max<uint8>(best, uint8(proto->SubClass - 1));
        }
        return best;
    }

    /*
     * 角色：按「专精页 1..4」定，默认 专精1 输出 / 2 支援 / 3 治疗 / 4 坦克。
     * 你们服哪个职业的专精页不是这个顺序，就在这里按 classId 分开写：
     *      if (classId == 16) return std::min<uint8>(spec - 1, 3);
     * 不按职业分开也能跑，只是那个职业的四档顺序会跟天赋页对不上。
     */
    uint8 RoleOfSpec(uint8 /*classId*/, uint8 spec)
    {
        if (spec == 0 || spec > 4)
            return 0;
        return uint8(spec - 1);
    }

    // 词条 3 的每级数值（带负号）= 满级值 / 5
    int32 DrPerLevel(uint8 armor, uint8 role)
    {
        if (armor > 3 || role > 3)
            return 0;
        return -int32(kDrMax[armor][role] / 5);
    }

    // 转化格 -> (属性, 类型)：下标 = 属性*4 + 类型（属性 0..4，类型 0 近战 / 1 远程 / 2 法术 / 3 护甲）
    inline uint8 ConvStat(uint8 conv) { return uint8(conv / 4); }
    inline uint8 ConvType(uint8 conv) { return uint8(conv % 4); }
    inline bool  ConvIsArmor(uint8 conv) { return ConvType(conv) == ASC_CONV_ARMOR; }
    inline float ConvPerRank(uint8 conv)
    {
        return ConvIsArmor(conv) ? float(ASC_CONV_ARMOR_PER_RANK) : float(ASC_CONV_PER_RANK);
    }

    // 单位 -> 归属玩家（宠物 / 图腾也算主人的，猎人术士单刷才带得动宝宝）
    inline Player* PlayerOf(Unit* unit)
    {
        if (!unit)
            return nullptr;
        if (unit->GetTypeId() == TYPEID_PLAYER)
            return unit->ToPlayer();
        if (Unit* owner = unit->GetOwner())
            if (owner->GetTypeId() == TYPEID_PLAYER)
                return owner->ToPlayer();
        return nullptr;
    }

    // 管理员不受专精限制（GM 命令要能随便测）
    inline bool IsAdmin(Player* player)
    {
        return player && player->GetSession()
            && player->GetSession()->GetSecurity() >= SEC_ADMINISTRATOR;
    }

    void ParseRanks(std::string const& text, uint8* out, uint8 count, uint8 maxValue)
    {
        std::stringstream ss(text);
        std::string token;
        uint8 i = 0;
        while (i < count && std::getline(ss, token, ','))
        {
            uint32 value = uint32(std::strtoul(token.c_str(), nullptr, 10));
            out[i++] = uint8(std::min(value, uint32(maxValue)));
        }
    }

    // CoA 定制职业的专精（ChrSpecs.dbc 的 SpecId，即 core.ascension_active_spec 的值）
    // 到神器界面专精页序号 1..4 的映射。
    // 神器界面的专精页顺序以客户端 ArtifactUI 的 AscTraits.lua 为准，并不是全部按 SpecId 排序：
    // 太阳祭司的页面顺序是 虔信(46) → 祝福(98) → 六翼天使(48) → 瓦尔基里(47)。
    // 名称统一后，界面页名与 ChrSpecs.dbc 的天赋专精名一致（如亡灵巫师 死亡/驱灵/霜寒）。
    struct ArtifactSpecIndexEntry
    {
        uint8  ClassId;
        uint16 SpecId;
        uint8  Index;
    };

    constexpr ArtifactSpecIndexEntry kArtifactSpecIndex[] =
    {
        // 12 野蛮人：猎头 残暴 先祖
        { 12,   1, 1 }, { 12,   2, 2 }, { 12,   3, 3 },
        // 13 巫医：暗影猎手 巫毒 酿造
        { 13,   4, 1 }, { 13,   5, 2 }, { 13,   6, 3 },
        // 14 恶魔猎手：邪能 屠戮 暴君
        { 14,   7, 1 }, { 14,   8, 2 }, { 14,   9, 3 },
        // 15 猎魔人：连弩 猎犬大师 审判 黑骑士
        { 15,  10, 1 }, { 15,  11, 2 }, { 15,  12, 3 }, { 15,  97, 4 },
        // 16 风暴使者：狂风 漩涡 闪电
        { 16,  13, 1 }, { 16,  14, 2 }, { 16,  15, 3 },
        // 17 克索诺斯骑士：地狱火 不屈 战争
        { 17,  16, 1 }, { 17,  17, 2 }, { 17,  18, 3 },
        // 18 守护者：角斗士 启示 先锋
        { 18,  19, 1 }, { 18,  20, 2 }, { 18,  21, 3 },
        // 19 圣殿骑士：誓约卫士 狂热者 十字军
        { 19,  22, 1 }, { 19,  23, 2 }, { 19,  24, 3 },
        // 20 血法师：织血 血腥 诅咒 不灭
        { 20,  25, 1 }, { 20,  26, 2 }, { 20,  27, 3 }, { 20,  99, 4 },
        // 21 游侠：神射 远行者 狂徒
        { 21,  28, 1 }, { 21,  29, 2 }, { 21,  30, 3 },
        // 22 时光术师：时间 永恒 法铸
        { 22,  31, 1 }, { 22,  32, 2 }, { 22,  33, 3 },
        // 23 亡灵巫师：死亡 驱灵 霜寒
        { 23,  34, 1 }, { 23,  35, 2 }, { 23,  36, 3 },
        // 24 炎术师：织焰 焚灭 龙裔
        { 24,  37, 1 }, { 24,  38, 2 }, { 24,  39, 3 },
        // 25 教徒：异端 腐化 神刃 无畏
        { 25,  40, 1 }, { 25,  41, 2 }, { 25,  42, 3 }, { 25,  96, 4 },
        // 26 唤星者：月之祭司 哨兵 守望者 月之守卫
        { 26,  43, 1 }, { 26,  44, 2 }, { 26,  45, 3 }, { 26, 100, 4 },
        // 27 太阳祭司：神器页顺序 虔信(46) 祝福(98) 六翼天使(48) 瓦尔基里(47)
        { 27,  46, 1 }, { 27,  98, 2 }, { 27,  48, 3 }, { 27,  47, 4 },
        // 28 工匠：爆破 机械 发明
        { 28,  49, 1 }, { 28,  50, 2 }, { 28,  51, 3 },
        // 29 剧毒术士：坚甲 追猎 织腐 祭祀
        { 29,  52, 1 }, { 29,  53, 2 }, { 29,  54, 3 }, { 29, 101, 4 },
        // 30 死神：噬诛 收割 统御
        { 30,  55, 1 }, { 30,  56, 2 }, { 30,  57, 3 },
        // 31 仪祭师：丛林守护者 荒野行者 山丘之王 地卜师
        { 31,  58, 1 }, { 31,  59, 2 }, { 31,  60, 3 }, { 31,  95, 4 },
        // 32 符文大师：铭刻 雕文 裂隙之刃
        { 32,  61, 1 }, { 32,  62, 2 }, { 32,  63, 3 },
    };

    uint8 ArtifactSpecIndex(uint8 classId, uint32 specId)
    {
        for (ArtifactSpecIndexEntry const& entry : kArtifactSpecIndex)
            if (entry.ClassId == classId && uint32(entry.SpecId) == specId)
                return entry.Index;
        return 0;
    }
}

// 解析一行神器存档字段：ap, energy, nodes, slots, funcs（base 为起始列，旧单行表前面多一列 spec 时 base=1）
static void AscParseArtifactRow(Field* fields, uint32 base, AscCharState& state)
{
    state.Ap     = std::min<uint32>(std::max<uint32>(fields[base + 0].Get<uint32>(), ASC_AP_MIN), ASC_AP_MAX);
    state.Energy = fields[base + 1].Get<uint32>();

    // 档位列只存「左栏 20 个能力转化」（48 个专精节点已删除）
    // 兼容老存档：68 值 = 48 节点 + 20 转化（取尾部 20）；63 值 = 48 节点 + 旧版 15 格；48 值只有节点
    {
        std::string const& text = fields[base + 2].Get<std::string>();
        std::vector<std::string> parts;
        {
            std::stringstream ss(text);
            std::string token;
            while (std::getline(ss, token, ','))
                parts.push_back(token);
        }
        uint32 const values = uint32(parts.size());

        auto val = [&](uint32 idx)
        {
            return uint8(std::min<uint32>(std::strtoul(parts[idx].c_str(), nullptr, 10), ASC_CONV_MAX));
        };

        if (values == ASC_CONV_COUNT)
        {
            for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
                state.Conv[i] = val(i);
        }
        else if (values >= 48u + ASC_CONV_COUNT)
        {
            uint32 const base2 = values - ASC_CONV_COUNT;
            for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
                state.Conv[i] = val(base2 + i);
        }
        else if (values >= 48u + 15u)
        {
            uint32 const base2 = values - 15u;
            for (uint8 i = 0; i < 15; ++i)
            {
                uint8 const rank = val(base2 + i);
                if (!rank)
                    continue;
                uint8 const attr = uint8(i / 3);
                uint8 const type = uint8(i % 3);
                state.Conv[uint32(attr) * 4 + type] = rank;
            }
        }
        for (uint8& rank : state.Conv)
            rank = std::min<uint8>(rank, ASC_CONV_MAX);
    }

    // 词条列：24 个值。老存档 28 个值（含已删的 能量/怒气/符文能量/生命上限）
    // 需要重映射：保留 0..22，把 26（每10秒回法力上限）落到新的 23。
    {
        std::string const& slotText = fields[base + 3].Get<std::string>();
        uint32 const slotValues = slotText.empty() ? 0 : uint32(std::count(slotText.begin(), slotText.end(), ',')) + 1;

        if (slotValues >= ASC_AFFIX_COUNT + 4)
        {
            std::array<uint8, ASC_AFFIX_COUNT + 4> old{};
            ParseRanks(slotText, old.data(), ASC_AFFIX_COUNT + 4, ASC_AFFIX_MAX);
            for (uint8 i = 0; i < 23; ++i)
                state.Affixes[i] = old[i];
            state.Affixes[23] = old[26];
        }
        else if (slotValues >= ASC_AFFIX_COUNT)
        {
            std::array<uint8, ASC_AFFIX_COUNT> parsed{};
            ParseRanks(slotText, parsed.data(), ASC_AFFIX_COUNT, ASC_AFFIX_MAX);
            state.Affixes = parsed;
        }
        else if (slotValues > 0 && slotValues <= 5)
        {
            std::array<uint8, ASC_AFFIX_COUNT> parsed{};
            ParseRanks(slotText, parsed.data(), ASC_AFFIX_COUNT, ASC_AFFIX_MAX);
            static uint8 const legacyMap[5] = { 1, 0, 8, 7, 4 };
            for (uint32 old = 0; old < slotValues; ++old)
                state.Affixes[legacyMap[old]] = std::min<uint8>(parsed[old], ASC_AFFIX_MAX);
        }
    }

    // 右侧两个功能位：ASC_FUNC_COUNT 个 0/1 值（老存档没有这列或全 0 -> 都没解锁）
    {
        std::string funcText = fields[base + 4].IsNull() ? std::string() : fields[base + 4].Get<std::string>();
        std::array<uint8, ASC_FUNC_COUNT> parsed{};
        ParseRanks(funcText, parsed.data(), ASC_FUNC_COUNT, ASC_FUNC_MAX);
        state.Func = parsed;
    }
}

AscArtifactMgr* AscArtifactMgr::instance()
{
    static AscArtifactMgr mgr;
    return &mgr;
}

void AscArtifactMgr::LoadConfig()
{
    _enabled = sConfigMgr->GetOption<bool>("AscArtifact.Enable", true);
    _energyPerLevel = sConfigMgr->GetOption<float>("AscArtifact.EnergyPerLevel", 0.0f);
    _leechFeedback  = sConfigMgr->GetOption<bool>("AscArtifact.SlotLeech.Feedback", false);
    _debugGate      = sConfigMgr->GetOption<bool>("AscArtifact.DebugGate", false);

    _rankMult[0] = sConfigMgr->GetOption<float>("AscArtifact.EnergyRank.Normal", 1.0f);
    _rankMult[1] = sConfigMgr->GetOption<float>("AscArtifact.EnergyRank.Elite", 3.0f);
    _rankMult[2] = sConfigMgr->GetOption<float>("AscArtifact.EnergyRank.RareElite", 5.0f);
    _rankMult[3] = sConfigMgr->GetOption<float>("AscArtifact.EnergyRank.Rare", 4.0f);
    _rankMult[4] = sConfigMgr->GetOption<float>("AscArtifact.EnergyRank.Boss", 20.0f);

    _loaded = true;
    LOG_INFO("module", "mod-asc-artifact: BUILD 2026-12-10 (specs={}, conv={} atkSel={} armorSel={})",
        uint32(ASC_SPEC_COUNT), uint32(ASC_CONV_COUNT),
        uint32(ASC_CONV_ATK_SELECT), uint32(ASC_CONV_ARMOR_SELECT));
    LOG_INFO("module", "mod-asc-artifact: loaded, enabled={}, EnergyPerLevel={:.2f}, "
        "rank mult normal/elite/rareelite/rare/boss = {:.1f}/{:.1f}/{:.1f}/{:.1f}/{:.1f}",
        _enabled, _energyPerLevel, _rankMult[0], _rankMult[1], _rankMult[2], _rankMult[3], _rankMult[4]);
}

void AscArtifactMgr::WarnMissingCarrier(uint32 spellId)
{
    {
        std::lock_guard<std::mutex> lock(_dataMutex);
        if (_warnedCarriers.count(spellId))
            return;
        _warnedCarriers.insert(spellId);
    }
    LOG_ERROR("module", "mod-asc-artifact: carrier spell {} missing from Spell.dbc, slot effect skipped. "
        "Spell.dbc must contain rows 18000001..18000026 (see AscArtifactMgr.cpp header comment).", spellId);
}

// 分档表里有没有这个角色（当前职业）的任何一行：
// 用来判断旧单行表的数据是否已经迁移过，避免把旧进度当成空档反复搬。
bool AscArtifactMgr::HasAnySpecRow(uint32 guid, uint8 classId) const
{
    QueryResult result = CharacterDatabase.Query(
        "SELECT 1 FROM mod_asc_artifact_spec WHERE guid = {} AND class_id = {} LIMIT 1",
        guid, uint32(classId));
    return bool(result);
}

// 读 (角色, 职业, 专精) 这一档的存档；查不到返回 false，state 保持默认空档。
bool AscArtifactMgr::LoadRow(uint32 guid, uint8 classId, uint8 spec, AscCharState& state) const
{
    state = AscCharState{};
    state.ClassId = classId;
    state.Spec = spec;
    state.Ap = ASC_AP_MIN;

    QueryResult result = CharacterDatabase.Query(
        "SELECT ap, energy, nodes, slots, funcs FROM mod_asc_artifact_spec "
        "WHERE guid = {} AND class_id = {} AND spec = {}",
        guid, uint32(classId), uint32(spec));
    if (result)
    {
        AscParseArtifactRow(result->Fetch(), 0, state);
        return true;
    }

    // 老存档迁移：分档表里还没有这个角色的任何行时，读旧单行表（旧表一个角色只有一行，
    // 按 guid 查即可；旧代码里的 class_id 只是参考记录，可能因转职过时）。
    // 旧数据归到它自己记录的 (class_id, spec) 档下，不复制给其它职业/专精。
    if (!HasAnySpecRow(guid, classId))
    {
        QueryResult legacy = CharacterDatabase.Query(
            "SELECT class_id, spec, ap, energy, nodes, slots, funcs FROM mod_asc_artifact_char "
            "WHERE guid = {}",
            guid);
        if (legacy)
        {
            Field* lf = legacy->Fetch();
            uint32 legacyClassRaw = lf[0].Get<uint32>();
            uint8 const legacyClass = legacyClassRaw ? uint8(legacyClassRaw) : classId;
            uint8 const legacySpec = uint8(std::min<uint32>(std::max<uint32>(lf[1].Get<uint32>(), 1), ASC_SPEC_COUNT));

            AscCharState old;
            old.ClassId = legacyClass;
            old.Spec = legacySpec;
            AscParseArtifactRow(lf, 2, old);

            if (legacyClass == classId && legacySpec == spec)
            {
                state = old;
                return true;   // Load 随后 Save 会把它写进分档表
            }

            // 旧数据属于别的职业/专精：先按旧档存进分档表，当前请求的档从空档开始，
            // 不吞掉旧进度也不误给其它职业/专精。
            CharacterDatabase.Execute(
                "REPLACE INTO mod_asc_artifact_spec (guid, class_id, spec, ap, energy, nodes, slots, funcs) "
                "VALUES ({}, {}, {}, {}, {}, '{}', '{}', '{}')",
                guid, uint32(legacyClass), uint32(legacySpec), old.Ap, old.Energy,
                JoinRanks(old.Conv.data(), ASC_CONV_COUNT).c_str(),
                JoinRanks(old.Affixes.data(), ASC_AFFIX_COUNT).c_str(),
                JoinRanks(old.Func.data(), ASC_FUNC_COUNT).c_str());
        }
    }

    return false;
}

// 角色当前激活的专精：
//   1) 天赋有投点：取投点最多的一系（与服务端 SyncSpec 同一口径）；
//   2) 天赋一点没投：沿用最近一次激活过的专精档（按 updated_at 最新一行），没有则 1。
uint8 AscArtifactMgr::ResolveActiveSpec(Player* player, uint8 classId) const
{
    if (!player)
        return 1;

    if (uint8 const talentSpec = TalentSpec(player))
        return std::min<uint8>(talentSpec, ASC_SPEC_COUNT);

    uint32 const guid = player->GetGUID().GetCounter();

    QueryResult result = CharacterDatabase.Query(
        "SELECT spec FROM mod_asc_artifact_spec WHERE guid = {} AND class_id = {} "
        "ORDER BY updated_at DESC LIMIT 1", guid, uint32(classId));
    if (result)
    {
        uint8 const spec = uint8(result->Fetch()[0].Get<uint32>());
        if (spec >= 1 && spec <= ASC_SPEC_COUNT)
            return spec;
    }

    // 还没迁入分档表的老角色：读旧单行表里记录的专精
    result = CharacterDatabase.Query(
        "SELECT spec FROM mod_asc_artifact_char WHERE guid = {} AND class_id = {} "
        "ORDER BY updated_at DESC LIMIT 1", guid, uint32(classId));
    if (result)
    {
        uint8 const spec = uint8(result->Fetch()[0].Get<uint32>());
        if (spec >= 1 && spec <= ASC_SPEC_COUNT)
            return spec;
    }

    return 1;
}

void AscArtifactMgr::Load(Player* player)
{
    if (!player || !_enabled)
        return;

    uint32 const guid = player->GetGUID().GetCounter();
    uint8 const classId = uint8(player->getClass());
    uint8 const spec = ResolveActiveSpec(player, classId);

    AscCharState state;
    LoadRow(guid, classId, spec, state);
    state.ClassId = classId;
    state.Spec = spec;

    { std::lock_guard<std::mutex> lock(_dataMutex); _states[guid] = state; }

    // 登录就把当前激活档写回分档表（同时镜像旧表）：
    // 既完成老存档的首次迁移，也让「最近激活的专精」有 updated_at 可查。
    Save(player);
    Apply(player);
    Push(player);
}

void AscArtifactMgr::Unload(uint32 guid)
{
    std::lock_guard<std::mutex> lock(_dataMutex);
    _states.erase(guid);
    _specTimer.erase(guid);
    _convSpellPower.erase(guid);
    _convArmor.erase(guid);
    _affixRegenTimer.erase(guid);
    _leechLogMs.erase(guid);
    _leechLogSum.erase(guid);
}

void AscArtifactMgr::Save(Player* player)
{
    if (!player)
        return;

    AscCharState* state = GetState(player);
    if (!state)
        return;

    // 档位列存放 20 个「能力转化」等级（旧版 48 个专精节点已删除，列名沿用 nodes 免得改表）
    std::string const convCsv = JoinRanks(state->Conv.data(), ASC_CONV_COUNT);
    // 右侧两个功能位：funcs 列存 2 个 0/1 值
    std::string const funcCsv = JoinRanks(state->Func.data(), ASC_FUNC_COUNT);
    std::string const slotCsv = JoinRanks(state->Affixes.data(), ASC_AFFIX_COUNT);

    uint32 const guid = player->GetGUID().GetCounter();
    uint32 const classId = uint32(player->getClass());

    // 按 (角色, 职业, 专精) 分档存：只有本角色本职业当前专精这一档会被读写、获得经验、加点
    CharacterDatabase.Execute(
        "REPLACE INTO mod_asc_artifact_spec (guid, class_id, spec, ap, energy, nodes, slots, funcs) "
        "VALUES ({}, {}, {}, {}, {}, '{}', '{}', '{}')",
        guid, classId, uint32(state->Spec), state->Ap, state->Energy,
        convCsv.c_str(), slotCsv.c_str(), funcCsv.c_str());

    // 旧单行表保留并同步为“当前激活档”的镜像快照，回滚/旧工具仍能读到同一份当前进度
    CharacterDatabase.Execute(
        "REPLACE INTO mod_asc_artifact_char (guid, class_id, ap, energy, nodes, slots, spec, funcs) "
        "VALUES ({}, {}, {}, {}, '{}', '{}', {}, '{}')",
        guid, classId, state->Ap, state->Energy,
        convCsv.c_str(), slotCsv.c_str(), uint32(state->Spec), funcCsv.c_str());
}

// 当前角色是否就在“当前职业 + 当前天赋专精”的激活档上（管理员不受专精限制）
bool AscArtifactMgr::IsCurrentSpec(Player* player) const
{
    if (!player)
        return false;
    if (IsAdmin(player))
        return true;

    AscCharState const* state = GetState(player->GetGUID().GetCounter());
    if (!state)
        return false;

    if (state->ClassId != uint8(player->getClass()))
        return false;

    uint8 const talentSpec = TalentSpec(player);
    return !talentSpec || talentSpec == state->Spec;
}

// 切换“当前激活专精”：保存旧专精档，载入/新建目标专精自己的档，再整套重刷并推送。
// 击杀能量与加点都只走 _states[guid] 这一档，所以切完之后经验/加点只属于当前专精。
void AscArtifactMgr::SwitchSpec(Player* player, uint8 spec)
{
    if (!player || !spec || spec > ASC_SPEC_COUNT)
        return;

    uint32 const guid = player->GetGUID().GetCounter();
    AscCharState* current = GetState(player);
    if (!current || current->Spec == spec)
        return;

    uint8 const classId = uint8(player->getClass());

    // 旧专精档先落盘（所有操作本来就即时 Save，这里是双保险）
    Save(player);

    AscCharState next;
    LoadRow(guid, classId, spec, next);
    next.ClassId = classId;
    next.Spec = spec;

    { std::lock_guard<std::mutex> lock(_dataMutex); _states[guid] = next; _affixRegenTimer.erase(guid); }

    // 目标专精成为当前激活档：立即落一行刷新 updated_at（天赋未投点时登录靠它找回）
    Save(player);

    // 换档后把旧专精的载体词条 / 能力转化全部按新档重刷（没有的会自动摘掉）
    Apply(player);
    Push(player);
}

AscCharState* AscArtifactMgr::GetState(Player* player)
{
    if (!player)
        return nullptr;

    std::lock_guard<std::mutex> lock(_dataMutex);
    auto it = _states.find(player->GetGUID().GetCounter());
    if (it == _states.end())
        return nullptr;

    // 老档 / 新登录的角色：职业 ID 用当前玩家补齐，角色主题才查得到
    it->second.ClassId = uint8(player->getClass());
    return &it->second;
}

AscCharState const* AscArtifactMgr::GetState(uint32 guid) const
{
    // 故意不在这里解析镜像映射：Load/Save/Apply/Push/Update 都靠 GetState(Player*) 找本人存档，
    // 一旦全局解析，给分身调 Save 就会把主人的档覆盖掉。只读型查询（AffixLevel/
    // LeechPercent/ConvApBonus）单独走 PerkOwner。
    std::lock_guard<std::mutex> lock(_dataMutex);
    auto it = _states.find(guid);
    return it == _states.end() ? nullptr : &it->second;
}

uint32 AscArtifactMgr::PerkOwner(uint32 guid) const
{
    std::lock_guard<std::mutex> lock(_dataMutex);
    auto it = _mirrors.find(guid);
    return it == _mirrors.end() ? guid : it->second;
}

void AscArtifactMgr::RegisterMirror(Player* owner, Player* bot)
{
    if (!owner || !bot)
        return;
    { std::lock_guard<std::mutex> lock(_dataMutex); _mirrors[bot->GetGUID().GetCounter()] = owner->GetGUID().GetCounter(); }
}

void AscArtifactMgr::UnregisterMirror(Player* bot)
{    if (!bot)
        return;

    uint32 const bg = bot->GetGUID().GetCounter();
    std::lock_guard<std::mutex> lock(_dataMutex);
    _mirrors.erase(bg);
    // 按分身 guid 记的差量缓存 / 计时器一并清掉，重建后从零开始，不会叠加旧值
    _convSpellPower.erase(bg);
    _convArmor.erase(bg);
    _affixRegenTimer.erase(bg);
    _leechLogMs.erase(bg);
    _leechLogSum.erase(bg);
}

bool AscArtifactMgr::IsMirror(uint32 guid) const
{
    std::lock_guard<std::mutex> lock(_dataMutex);
    return _mirrors.find(guid) != _mirrors.end();
}

void AscArtifactMgr::SyncPerksTo(Player* owner, Player* bot, uint32 diff)
{
    if (!owner || !bot || !bot->IsInWorld())
        return;

    AscCharState const* state = GetState(owner->GetGUID().GetCounter());
    if (!state)
        return;

    RegisterMirror(owner, bot);   // 幂等：每拍写一次同样的映射

    // 21 条载体光环（词条数值是 ChangeAmount 写进 AuraEffect 的，不搬就一点效果都没有）。
    // 分身是真 Player，m_spellMods 容器在，冷却/群攻范围那 2 条 SPELLMOD 载体也一起挂。
    SyncAffixCarriersTo(owner, bot, true);

    uint32 const bg = bot->GetGUID().GetCounter();

    // 能力转化「法术强度 / 护甲」：按主人的属性与加点算，只给分身补差量。
    // 攻强那两格走 OnPlayerAfterUpdateAttackPowerAndDamage 钩子（ConvApBonus 内部解析映射）。
    int32 const wantSp = int32(ConvSpellPower(owner));
    int32 deltaSp = 0;
    { std::lock_guard<std::mutex> lock(_dataMutex); int32& curSp = _convSpellPower[bg]; deltaSp = wantSp - curSp; if (deltaSp) curSp = wantSp; }
    if (deltaSp)
        bot->ApplySpellPowerBonus(deltaSp, true);

    int32 const wantArmor = int32(ConvArmor(owner));
    int32 deltaArmor = 0;
    { std::lock_guard<std::mutex> lock(_dataMutex); int32& curArmor = _convArmor[bg]; deltaArmor = wantArmor - curArmor; if (deltaArmor) curArmor = wantArmor; }
    if (deltaArmor)
        bot->HandleStatFlatModifier(UNIT_MOD_ARMOR, TOTAL_VALUE, float(deltaArmor), true);

    // 纯 C++ 词条「每 10 秒回最大法力 2%/级」：主流程 Update 跳过分身，这里按主人等级补结算。
    // 攻击回血与技能目标+1 不用搬 —— DealDamageHook / OnSpellBeforeEffects 靠
    // LeechPercent / AffixLevel 查 guid，映射建好后自动读到主人。
    ApplyAffixRegen(bot, *state, diff);
}

void AscArtifactMgr::Apply(Player* player)
{
    AscCharState* state = GetState(player);
    if (!state)
        return;

    // 先把所有载体摘掉再按当前等级重挂，避免换专精/洗点后残留旧数值。
    ApplyAffixes(player, *state);
    RefreshConvSpellPower(player);
    RefreshConvArmor(player);
}

void AscArtifactMgr::ApplyAffixes(Player* player, AscCharState const& state)
{
    // 词条 0（技能目标）已改成纯 C++，清掉旧版本挂在身上的 JUMP_TARGETS 载体，
    // 否则老存档角色会一直带着“+2 才多一个目标、半径 10×N 码”的旧数值。
    if (player->HasAura(CARRIER_TARGETS))
        player->RemoveAura(CARRIER_TARGETS);

    // 词条 20 从「暴击等级评级（18000018）」换成「百分比暴击（18000013）」，
    // 老存档身上可能还挂着评级载体，同样摘掉。
    if (player->HasAura(CARRIER_RATING_CRIT))
        player->RemoveAura(CARRIER_RATING_CRIT);

    // 词条 3「受到伤害」按 (护甲 × 角色) 分档：实际值 = 等级 × 每级，每级由 kDrMax 表算
    uint8 const drArmor = ArmorTypeOf(player);
    uint8 const drRole  = RoleOfSpec(uint8(player->getClass()), state.Spec);
    int32 const drPer   = DrPerLevel(drArmor, drRole);

    for (uint8 affix = 0; affix < ASC_AFFIX_COUNT; ++affix)
    {
        uint8 const level = state.Affixes[affix];

        for (AscCarrier const& carrier : CarriersFor(affix))
        {
            if (!carrier.Spell)
                continue;

            if (!sSpellMgr->GetSpellInfo(carrier.Spell))
            {
                WarnMissingCarrier(carrier.Spell);
                continue;
            }

            if (!level)
            {
                if (player->HasAura(carrier.Spell))
                    player->RemoveAura(carrier.Spell);
                continue;
            }

            // AddAura 先按 DBC 的 BasePoints 建出来，ChangeAmount 再重跑
            // CalculateSpellMod，把 SpellModifier 换成我们的数值。
            Aura* aura = player->GetAura(carrier.Spell);
            if (!aura)
                aura = player->AddAura(carrier.Spell, player);
            if (!aura)
                continue;

            if (AuraEffect* effect = aura->GetEffect(carrier.Effect))
                effect->ChangeAmount(affix == ASC_AFFIX_DMG_TAKEN
                    ? int32(level) * drPer
                    : int32(level) * carrier.PerLevel + carrier.Base);
        }
    }

    // 攻击回血 / 每 10 秒回法力上限 是纯 C++ 词条，
    // 不进光环，靠 DealDamageHook 与 Update 里的 10 秒结算。
}

/*
 * 把玩家身上的词条载体（那 21 条光环型词条）按同样的数值克隆给镜像分身。
 *
 * 为什么要单独搬：词条的数值不在 Spell.dbc 里，是 ApplyAffixes() 里用
 * `AuraEffect::ChangeAmount(等级 × 每级 + 起始)` 一 role 一 role 写进 AuraEffect 的，
 * 镜像身上没有这些光环，就吃不到任何词条。
 *
 * 哪几条不在这里搬：
 *   - 0 技能目标已改纯 C++，在 OnSpellBeforeEffects 里靠 AffixLevel 查（分身 guid 会解析成主人）。
 *   - 1 攻击回血走 DealDamageHook / LeechPercent，同样靠 guid 映射认主人。
 *   - 23 每 10 秒回法力走 SyncPerksTo -> ApplyAffixRegen（按主人等级，回血回蓝给分身自己）。
 *   - 7 冷却 / 8 群攻范围两条 SPELLMOD 型：只有 includeSpellMods 且目标是真 Player 时才挂
 *     （Player 有 m_spellMods 容器）；Creature 目标挂了也无效，直接跳过。
 */
void AscArtifactMgr::SyncAffixCarriersTo(Player* player, Unit* target, bool includeSpellMods)
{
    // 目标可以是 Creature（老宠物镜像）也可以是真 Player（玩家镜像分身）。
    // 早先这里挡掉了 IsPlayer()，导致给分身预留的接口一直调不动。
    if (!player || !target)
        return;

    AscCharState const* state = GetState(player->GetGUID().GetCounter());
    if (!state)
        return;

    // 词条 3 跟着主人的 (护甲 × 角色) 分档走，分身吃的是同一份数值
    int32 const drPer = DrPerLevel(ArmorTypeOf(player),
        RoleOfSpec(uint8(player->getClass()), state->Spec));

    for (uint8 affix = 0; affix < ASC_AFFIX_COUNT; ++affix)
    {
        uint8 const level = state->Affixes[affix];

        for (AscCarrier const& carrier : CarriersFor(affix))
        {
            if (!carrier.Spell)
                continue;

            // 词条 0「技能目标」已改纯 C++，永远不挂载体。
            // 冷却 / 群攻范围这两条是 SPELLMOD 型，只有真 Player 目标有 m_spellMods 容器；
            // Creature 目标（或调用方没开 includeSpellMods）就跳过，免得挂一条无效光环。
            if (carrier.Spell == CARRIER_TARGETS)
                continue;
            if ((carrier.Spell == CARRIER_COOLDOWN || carrier.Spell == CARRIER_RADIUS) &&
                (!includeSpellMods || !target->IsPlayer()))
                continue;

            if (!sSpellMgr->GetSpellInfo(carrier.Spell))
                continue;

            if (!level)
            {
                if (target->HasAura(carrier.Spell))
                    target->RemoveAura(carrier.Spell);
                continue;
            }

            Aura* aura = target->GetAura(carrier.Spell);
            if (!aura)
            {
                // 用玩家当施法者，跟玩家自己身上那条完全同源
                aura = player->AddAura(carrier.Spell, target);
                if (!aura)
                    continue;
                aura->SetDuration(-1);
            }

            if (AuraEffect* effect = aura->GetEffect(carrier.Effect))
            {
                int32 const want = affix == ASC_AFFIX_DMG_TAKEN
                    ? int32(level) * drPer
                    : int32(level) * carrier.PerLevel + carrier.Base;
                if (effect->GetAmount() != want)
                    effect->ChangeAmount(want);
            }
        }
    }
}

char const* AscArtifactMgr::AffixName(uint8 affix)
{
    return affix < ASC_AFFIX_COUNT ? g_AffixNames[affix] : "?";
}

void AscArtifactMgr::DrInfo(Player* player, uint32& armor, uint32& role, uint32* maxOut) const
{
    uint8 a = 0;
    uint8 r = 0;

    if (player)
    {
        a = ArmorTypeOf(player);
        AscCharState const* state = GetState(player->GetGUID().GetCounter());
        r = RoleOfSpec(uint8(player->getClass()), state ? state->Spec : 1);
    }

    armor = a;
    role  = r;

    if (maxOut)
        for (uint8 i = 0; i < 4; ++i)
            maxOut[i] = kDrMax[a][i];
}

uint32 AscArtifactMgr::Points(Player* player) const
{
    uint32 const guid = player ? player->GetGUID().GetCounter() : uint32(0);
    AscCharState const* state = GetState(guid);
    return state ? uint32(state->Ap) : 0;
}

uint32 AscArtifactMgr::Spent(Player* player) const
{
    uint32 const guid = player ? player->GetGUID().GetCounter() : uint32(0);
    AscCharState const* state = GetState(guid);
    if (!state)
        return 0;

    uint32 spent = 0;
    for (uint8 rank : state->Conv)
        spent += rank;
    for (uint8 rank : state->Affixes)
        spent += rank;
    for (uint8 rank : state->Func)
        spent += rank;
    return spent;
}

uint32 AscArtifactMgr::Available(Player* player) const
{
    uint32 const points = Points(player);
    uint32 const spent = Spent(player);
    return points > spent ? points - spent : 0;
}

uint8 AscArtifactMgr::CurrentSpec(Player* player) const
{
    uint32 const guid = player ? player->GetGUID().GetCounter() : uint32(0);
    AscCharState const* state = GetState(guid);
    return state ? state->Spec : uint8(1);
}

bool AscArtifactMgr::SetAp(Player* player, uint32 ap)
{
    AscCharState* state = GetState(player);
    if (!state)
        return false;

    ap = std::min(std::max(ap, uint32(ASC_AP_MIN)), uint32(ASC_AP_MAX));

    if (ap < Spent(player))
        return false;

    state->Ap = ap;
    state->Energy = 0;

    Save(player);
    Apply(player);
    Push(player);
    return true;
}

bool AscArtifactMgr::AddEnergy(Player* player, uint32 energy)
{
    AscCharState* state = GetState(player);
    if (!state || !energy)
        return false;

    // 经验只属于角色当前职业 + 当前专精的神器：天赋刚换系时先切到新专精档
    if (!IsCurrentSpec(player))
    {
        SyncSpec(player);
        state = GetState(player);
        if (!state || !IsCurrentSpec(player))
            return false;
    }

    state->Energy += energy;

    bool leveled = false;
    while (state->Ap < ASC_AP_MAX)
    {
        uint32 need = uint32(ASC_AP_BASE * std::pow(ASC_AP_RATE, double(state->Ap) - 1.0));
        if (!need)
            need = ASC_AP_BASE;

        if (state->Energy < need)
            break;

        state->Energy -= need;
        ++state->Ap;
        leveled = true;
    }

    Save(player);

    if (leveled)
    {
        Apply(player);
        Push(player);

        // 升级那一下必须让人看见，不然“打怪有没有给能量”完全无感
        if (player->GetSession())
        {
            ChatHandler handler(player->GetSession());
            handler.PSendSysMessage("|cffffd200神器|r 升到 {} 级，当前可用 {} 点。",
                uint32(state->Ap), Points(player));
        }
    }
    else if (player->GetSession())
    {
        // 没升级也不静默：推一条轻量能量行（ASCART~K~能量~升下一级所需~等级~可用点），
        // 面板里的等级条靠它就实时走，不用整包 Push
        uint32 const need = (state->Ap < ASC_AP_MAX)
            ? uint32(ASC_AP_BASE * std::pow(ASC_AP_RATE, double(state->Ap) - 1.0))
            : 0;

        ChatHandler handler(player->GetSession());
        handler.SendSysMessage("ASCART~K~" + std::to_string(state->Energy)
            + "~" + std::to_string(need)
            + "~" + std::to_string(uint32(state->Ap))
            + "~" + std::to_string(Points(player)));
    }

    return true;
}

bool AscArtifactMgr::SetAffix(Player* player, uint8 affix, uint8 level)
{
    AscCharState* state = GetState(player);
    if (!state || affix >= ASC_AFFIX_COUNT)
        return false;

    // 只能用点数加当前职业 + 当前专精这一档神器的词条
    if (!IsCurrentSpec(player))
        return false;

    // 词条不设人物等级门槛：24 条全解锁，5 级全开，玩家自己挑（总预算 70 点）。
    level = std::min(level, ASC_AFFIX_MAX);

    // 扣点合法性：换掉旧值以后总花费不能超过可用点数。
    uint32 const spentWithoutThis = Spent(player) - state->Affixes[affix];
    if (spentWithoutThis + level > Points(player))
        return false;

    // 词条另有 70 点硬预算（24 条 × 5 级的一半封顶）：节点/转化没点满时，也不能把省下的点全砸到词条上。
    uint32 affixTotal = level;
    for (uint8 i = 0; i < ASC_AFFIX_COUNT; ++i)
        if (i != affix)
            affixTotal += state->Affixes[i];
    if (affixTotal > ASC_AFFIX_POINTS)
        return false;

    state->Affixes[affix] = level;

    Save(player);
    ApplyAffixes(player, *state);
    Push(player);
    return true;
}

bool AscArtifactMgr::SetConv(Player* player, uint8 conv, uint8 rank)
{
    AscCharState* state = GetState(player);
    if (!state || conv >= ASC_CONV_COUNT)
        return false;

    // 只能用点数加当前职业 + 当前专精这一档神器的能力转化
    if (!IsCurrentSpec(player))
        return false;

    rank = std::min(rank, ASC_CONV_MAX);

    // 左栏能力转化跟专精无关，切系不掉；这里不做专精校验，只校验点数与“每组只能选 1 格”
    uint32 const spentWithoutThis = Spent(player) - state->Conv[conv];
    if (spentWithoutThis + rank > Points(player))
        return false;

    // 双组名额：攻强/法强那 15 格一组、护甲那 5 格一组，各自只能给 1 格加点（退点不受限）
    bool const armorGroup = ConvIsArmor(conv);
    uint8 const cap = armorGroup ? ASC_CONV_ARMOR_SELECT : ASC_CONV_ATK_SELECT;
    if (rank > 0 && state->Conv[conv] == 0
        && ConvSelectedCount(player->GetGUID().GetCounter(), armorGroup) >= cap)
        return false;

    if (state->Conv[conv] == rank)
        return true;

    state->Conv[conv] = rank;

    Save(player);
    RefreshConvSpellPower(player);
    RefreshConvArmor(player);
    Push(player);
    return true;
}

float AscArtifactMgr::ConvApBonus(Player* player, bool ranged) const
{
    if (!player)
        return 0.0f;

    // 分身走主人的加点（属性两边一样，按主人那份算）；攻强由
    // OnPlayerAfterUpdateAttackPowerAndDamage 钩子加进 attPowerMod。
    AscCharState const* state = GetState(PerkOwner(player->GetGUID().GetCounter()));
    if (!state)
        return 0.0f;

    uint8 const type = ranged ? ASC_CONV_RANGED_AP : ASC_CONV_MELEE_AP;
    float total = 0.0f;
    for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
    {
        if (ConvType(i) != type || !state->Conv[i])
            continue;
        float const pct = float(state->Conv[i]) * ConvPerRank(i) / 100.0f;
        total += float(player->GetStat(Stats(ConvStat(i)))) * pct;
    }
    return total;
}

float AscArtifactMgr::ConvSpellPower(Player* player) const
{
    if (!player)
        return 0.0f;

    AscCharState const* state = GetState(player->GetGUID().GetCounter());
    if (!state)
        return 0.0f;

    float total = 0.0f;
    for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
    {
        if (ConvType(i) != ASC_CONV_SPELL_POWER || !state->Conv[i])
            continue;
        float const pct = float(state->Conv[i]) * ConvPerRank(i) / 100.0f;
        total += float(player->GetStat(Stats(ConvStat(i)))) * pct;
    }
    return total;
}

void AscArtifactMgr::RefreshConvSpellPower(Player* player)
{
    if (!player)
        return;

    uint32 const guid = player->GetGUID().GetCounter();
    if (!GetState(guid))
        return;

    int32 const want = int32(ConvSpellPower(player));
    int32 delta = 0;
    { std::lock_guard<std::mutex> lock(_dataMutex); int32& cached = _convSpellPower[guid]; delta = want - cached; if (delta) cached = want; }
    if (!delta)
        return;

    player->ApplySpellPowerBonus(delta, true);
}

float AscArtifactMgr::ConvArmor(Player* player) const
{
    if (!player)
        return 0.0f;

    AscCharState const* state = GetState(player->GetGUID().GetCounter());
    if (!state)
        return 0.0f;

    float total = 0.0f;
    for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
    {
        if (ConvType(i) != ASC_CONV_ARMOR || !state->Conv[i])
            continue;
        float const pct = float(state->Conv[i]) * float(ASC_CONV_ARMOR_PER_RANK) / 100.0f;
        total += float(player->GetStat(Stats(ConvStat(i)))) * pct;
    }
    return total;
}

void AscArtifactMgr::RefreshConvArmor(Player* player)
{
    if (!player)
        return;

    uint32 const guid = player->GetGUID().GetCounter();
    if (!GetState(guid))
        return;

    int32 const want = int32(ConvArmor(player));
    int32 delta = 0;
    { std::lock_guard<std::mutex> lock(_dataMutex); int32& cached = _convArmor[guid]; delta = want - cached; if (delta) cached = want; }
    if (!delta)
        return;

    // 和护甲光环一样走 UNIT_MOD_ARMOR 的 TOTAL_VALUE 平铺加成，只补差量，不覆盖别的来源
    player->HandleStatFlatModifier(UNIT_MOD_ARMOR, TOTAL_VALUE, float(delta), true);
}

uint8 AscArtifactMgr::ConvSelectedCount(uint32 guid, bool armorGroup) const
{
    AscCharState const* state = GetState(guid);
    if (!state)
        return 0;

    uint8 sel = 0;
    for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
        if (state->Conv[i] && ConvIsArmor(i) == armorGroup)
            ++sel;
    return sel;
}

bool AscArtifactMgr::SetSpec(Player* player, uint8 spec)
{
    AscCharState* state = GetState(player);
    if (!state || !spec || spec > ASC_SPEC_COUNT)
        return false;

    // 普通玩家只能把当前激活专精设成天赋对应的那一系（天赋没投点时允许先选一系）
    if (!IsAdmin(player))
    {
        uint8 const talentSpec = TalentSpec(player);
        if (talentSpec && talentSpec != spec)
            return false;
    }

    if (state->Spec == spec)
        return true;

    // 切换专精 = 切换神器档位：载入该专精自己的进度并整套重刷/推送
    SwitchSpec(player, spec);
    return true;
}

bool AscArtifactMgr::UpgradeAffix(Player* player, uint8 affix)
{
    AscCharState* state = GetState(player);
    if (!state || affix >= ASC_AFFIX_COUNT)
        return false;

    if (state->Affixes[affix] >= ASC_AFFIX_MAX)
        return false;

    if (!Available(player))
        return false;

    return SetAffix(player, affix, uint8(state->Affixes[affix] + 1));
}

void AscArtifactMgr::Reset(Player* player)
{
    AscCharState* state = GetState(player);
    if (!state)
        return;

    // 只清当前激活档（当前职业 + 当前专精）的转化/词条/功能位，不动其它专精自己的档位
    state->Conv.fill(0);
    state->Affixes.fill(0);
    state->Func.fill(0);
    state->Energy = 0;

    Save(player);
    Apply(player);
    RefreshConvSpellPower(player);
    RefreshConvArmor(player);
    Push(player);
}

uint8 AscArtifactMgr::AffixLevel(uint32 guid, uint8 affix) const
{
    // 分身 guid 会被解析成主人 guid：纯 C++ 词条（技能目标 +1 / 攻击回血）
    // 全靠这个入口查等级，映射建好后就自动跟着主人加点走。
    AscCharState const* state = GetState(PerkOwner(guid));
    if (!state || affix >= ASC_AFFIX_COUNT)
        return 0;
    return state->Affixes[affix];
}

/*
 * 神器界面「加点」判定：左栏 20 格能力转化 + 24 条词条 + 右侧 2 个功能位，任一 rank > 0 就算花掉过点数。
 * 注意：两个功能位自己有 Func 字段，解锁判定走 FuncRank()，不再用这个。
 */
bool AscArtifactMgr::HasSpentPoints(uint32 guid) const
{
    AscCharState const* state = GetState(guid);
    if (!state)
        return false;

    for (uint8 rank : state->Conv)
        if (rank)
            return true;
    for (uint8 rank : state->Affixes)
        if (rank)
            return true;
    for (uint8 rank : state->Func)
        if (rank)
            return true;

    return false;
}

uint8 AscArtifactMgr::FuncRank(uint32 guid, uint8 func) const
{
    AscCharState const* state = GetState(guid);
    if (!state || func >= ASC_FUNC_COUNT)
        return 0;
    return state->Func[func];
}

char const* AscArtifactMgr::FuncName(uint8 func)
{
    switch (func)
    {
        case ASC_FUNC_PET_ECHO: return "宠物+1";
        case ASC_FUNC_MIRROR:   return "镜像分身";
        default:                return "?";
    }
}

/*
 * 右侧功能位加点：和词条同一套口径——1 点 = 1 级，最高 1 级（0/1）。
 * 退点（rank = 0）不看可用点数，只扣钱不怕没点。
 */
bool AscArtifactMgr::SetFunc(Player* player, uint8 func, uint8 rank)
{
    AscCharState* state = GetState(player);
    if (!state || func >= ASC_FUNC_COUNT)
        return false;

    // 只能用点数加当前职业 + 当前专精这一档神器的功能位
    if (!IsCurrentSpec(player))
        return false;

    rank = std::min(rank, ASC_FUNC_MAX);

    if (state->Func[func] == rank)
        return true;

    uint32 const spentWithoutThis = Spent(player) - state->Func[func];
    if (spentWithoutThis + rank > Points(player))
        return false;

    state->Func[func] = rank;

    Save(player);
    Push(player);
    return true;
}

uint8 AscArtifactMgr::ConvRank(uint32 guid, uint8 conv) const
{
    AscCharState const* state = GetState(guid);
    if (!state || conv >= ASC_CONV_COUNT)
        return 0;
    return state->Conv[conv];
}

int32 AscArtifactMgr::LeechPercent(uint32 guid) const
{
    // 词条「攻击回血」每级 +2%，5 级 = 10% 生命偷取
    return int32(float(AffixLevel(guid, ASC_AFFIX_LEECH)) * ASC_AFFIX_LEECH_PER);
}

void AscArtifactMgr::TalentPoints(Player* player, uint32 (&out)[ASC_SPEC_COUNT]) const
{
    for (uint8 i = 0; i < ASC_SPEC_COUNT; ++i)
        out[i] = 0;

    if (!player)
        return;

    PlayerTalentMap const& talents = player->GetTalentMap();
    for (auto const& entry : talents)
    {
        PlayerTalent* talent = entry.second;
        if (!talent || talent->State == PLAYERSPELL_REMOVED || !talent->IsInSpec(player->GetActiveSpec()))
            continue;

        TalentEntry const* talentInfo = sTalentStore.LookupEntry(talent->talentID);
        if (!talentInfo)
            continue;

        TalentTabEntry const* tab = sTalentTabStore.LookupEntry(talentInfo->TalentTab);
        if (!tab || tab->tabpage >= ASC_SPEC_COUNT)
            continue;

        uint8 rank = 0;
        for (uint8 r = 0; r < MAX_TALENT_RANK; ++r)
        {
            if (talentInfo->RankID[r] && entry.first == talentInfo->RankID[r])
            {
                rank = uint8(r + 1);
                break;
            }
        }
        out[tab->tabpage] += rank;
    }
}

uint8 AscArtifactMgr::TalentSpec(Player* player) const
{
    if (!player)
        return 0;

    // CoA 定制职业的"当前专精"不是经典天赋投点：定制职业的 character_talent 没有行，
    // 按 TalentPoints 统计永远为 0，导致全部退回旧的 spec=1（例如亡灵巫师永远锁在"死亡"，
    // 实际当前专精可能是"驱灵" = SpecId 35 = 神器第 2 页）。
    // 这里直接取服务端的当前专精选择（ChrSpecs.dbc 的 SpecId），再换算成神器页面序号。
    uint8 const classId = uint8(player->getClass());
    if (IsAscensionCustomClassId(classId))
    {
        uint32 const activeSpecId = GetAscensionActiveSpecialization(player);
        if (!activeSpecId)
            return 0;   // 还没选专精：视为未定，不锁
        return ArtifactSpecIndex(classId, activeSpecId);
    }

    // 自己数，不用 Player::GetTalentTreePoints：那个只认 tabpage < 3，
    // 4 系职业的第 4 页会被漏掉，正好就是血法师“不灭”那一页。
    uint32 pts[ASC_SPEC_COUNT] = { 0 };
    TalentPoints(player, pts);

    uint32 total = 0;
    for (uint32 v : pts)
        total += v;

    if (!total)            // 天赋一点没投 = 专精未定
        return 0;

    uint8 best = 1;
    uint32 bestPts = pts[0];
    for (uint8 i = 1; i < ASC_SPEC_COUNT; ++i)
    {
        if (pts[i] > bestPts)
        {
            bestPts = pts[i];
            best = uint8(i + 1);
        }
    }
    return best;
}

void AscArtifactMgr::SyncSpec(Player* player)
{
    AscCharState* state = GetState(player);
    if (!state)
        return;

    // GM 手动指定的专精不要被自动拉回去
    if (IsAdmin(player))
        return;

    uint8 const talentSpec = TalentSpec(player);
    if (!talentSpec || state->Spec == talentSpec)
        return;

    // 天赋换系 = 换到新专精自己的神器档位（旧档保留，新档载入/新建并整套重刷推送）
    SwitchSpec(player, talentSpec);
}

void AscArtifactMgr::ApplyAffixRegen(Player* player, AscCharState const& state, uint32 diff)
{
    uint32 const guid = player->GetGUID().GetCounter();

    uint8 const manaRank = state.Affixes[ASC_AFFIX_MANA_REGEN];

    if (!manaRank || !player->IsAlive())
    {
        { std::lock_guard<std::mutex> lock(_dataMutex); _affixRegenTimer.erase(guid); }
        return;
    }

    // 每级 2% 最大法力 / 10 秒（满 5 级 10%）
    uint32 const maxMana = player->GetMaxPower(POWER_MANA);
    int32 const gain = int32(double(maxMana) * double(manaRank) * double(ASC_AFFIX_MANA_PER) / 100.0);
    if (gain <= 0) return;

    int32 ticks = 0;
    {
        std::lock_guard<std::mutex> lock(_dataMutex);
        uint32& timer = _affixRegenTimer[guid];
        timer += diff;
        while (timer >= ASC_AFFIX_REGEN_INTERVAL)
        {
            timer -= ASC_AFFIX_REGEN_INTERVAL;
            ++ticks;
        }
    }
    if (ticks > 0 && player->GetPower(POWER_MANA) < maxMana)
        player->ModifyPower(POWER_MANA, gain * ticks);
}

void AscArtifactMgr::Update(Player* player, uint32 diff)
{
    if (!player)
        return;

    AscCharState* state = GetState(player);
    if (!state)
        return;

    // 能力转化里的法强/护甲：换了装 / 加了 buff 要跟着修正差量
    RefreshConvSpellPower(player);
    RefreshConvArmor(player);

    // 专精每 2 秒跟天赋对一次（镜像分身按专精挑轮换表，这里保持 Spec 新鲜）
    bool syncSpec = false;
    {
        std::lock_guard<std::mutex> lock(_dataMutex);
        uint32& st = _specTimer[player->GetGUID().GetCounter()];
        st += diff;
        if (st >= 2000)
        {
            st = 0;
            syncSpec = true;
        }
    }
    if (syncSpec)
        SyncSpec(player);

    /*
     * 词条 3「受到伤害」的护甲档：换了甲（布/皮/锁/板）就要按新档位重算重挂，
     * 否则身上一直挂着旧数值。第一次 Update 只记档位（登录时 Apply 已经算过一遍）。
     */
    {
        uint32 const guid = player->GetGUID().GetCounter();
        uint8 const armor = ArmorTypeOf(player);
        bool reapply = false;
        {
            std::lock_guard<std::mutex> lock(_dataMutex);
            uint8& last = _drArmor[guid];
            if (last != uint8(armor + 1))
            {
                bool const first = (last == 0);
                last = uint8(armor + 1);
                if (!first)
                    reapply = true;
            }
        }
        if (reapply)
        {
            ApplyAffixes(player, *state);
            Push(player);
        }
    }

    // 词条「每 10 秒回法力上限 %」：纯 C++，10 秒结算一次
    ApplyAffixRegen(player, *state, diff);
}

void AscArtifactMgr::OnKill(Player* killer, Creature* victim)
{
    if (!killer || !victim)
        return;

    if (_energyPerLevel > 0.0)
    {
        // 同一次击杀可能从 OnPlayerCreatureKill / OnPlayerCreatureKilledByPet / OnUnitDeath
        // 好几条钩子进来（分身还带宠物、炮台、地雷），按生物 guid 只发一次：
        // 不这么做，分身打死一只怪主人会拿到两三份能量。60 秒后清掉旧记录，
        // 免得这张表跟着服务器一直涨。
        uint32 const now = getMSTime();
        uint32 const creatureGuid = victim->GetGUID().GetCounter();
        {
            std::lock_guard<std::mutex> lock(_dataMutex);
            for (auto it = _energyKillStamp.begin(); it != _energyKillStamp.end(); )
            {
                if (now - it->second > 60000u)
                    it = _energyKillStamp.erase(it);
                else
                    ++it;
            }

            if (_energyKillStamp.count(creatureGuid))
                return;
            _energyKillStamp[creatureGuid] = now;
        }

        double const mult = EnergyRankMultiplier(victim);
        double const raw = _energyPerLevel * double(std::max<uint32>(1, victim->GetLevel())) * mult;
        // 能量只给角色当前职业 + 当前专精的神器：先把天赋专精同步到最新（GM 不受影响）
        SyncSpec(killer);
        AddEnergy(killer, std::max<uint32>(1, uint32(raw)));
    }
}

// 原版五种怪的 rank 映射：
//   0 普通 CREATURE_ELITE_NORMAL / 1 精英 ELITE / 2 稀有精英 RAREELITE
//   4 稀有 RARE / 3 世界BOSS WORLDBOSS（副本 BOSS 常是 1 + DUNGEON_BOSS 标记）
double AscArtifactMgr::EnergyRankMultiplier(Creature* victim) const
{
    if (!victim)
        return _rankMult[0];

    if (victim->IsDungeonBoss() || victim->isWorldBoss())
        return _rankMult[4];

    switch (victim->GetCreatureTemplate()->rank)
    {
        case CREATURE_ELITE_ELITE:     return _rankMult[1];
        case CREATURE_ELITE_RAREELITE: return _rankMult[2];
        case CREATURE_ELITE_RARE:      return _rankMult[3];
        case CREATURE_ELITE_WORLDBOSS: return _rankMult[4];
        default:                       return _rankMult[0];
    }
}

// ============ 战斗钩子：词条「攻击回血」在这里结算 ============
uint32 AscArtifactMgr::DealDamageHook(Unit* attacker, Unit* victim, uint32 damage, uint8 damageType)
{
    (void)damageType;

    if (!_enabled || !_loaded || !damage || !attacker || !victim || attacker == victim)
        return damage;

    Player* atkPl = PlayerOf(attacker);
    if (!atkPl || atkPl->IsFriendlyTo(victim))
        return damage;

    // 词条「攻击回血」：纯 C++，按造成伤害的 % 回血
    int32 const slotPct = LeechPercent(atkPl->GetGUID().GetCounter());
    if (slotPct <= 0 || !atkPl->IsAlive())
        return damage;

    uint32 const heal = uint32(double(damage) * double(slotPct) / 100.0);
    if (!heal)
        return damage;

    uint32 const aguid = atkPl->GetGUID().GetCounter();
    int32 gain = 0;

    // 原版吸血（31317 吸血鬼光环）是「proc -> CastCustomSpell(真治疗法术 31285)」，
    // 走完整治疗链路才有绿字。我们手上没有治疗效果的载体行，用 HealBySpell 等价实现。
    if (SpellInfo const* logSpell = sSpellMgr->GetSpellInfo(ASC_LEECH_LOG_SPELL))
    {
        HealInfo healInfo(atkPl, atkPl, heal, logSpell, SpellSchoolMask(logSpell->SchoolMask));
        gain = atkPl->HealBySpell(healInfo, false);
    }
    else
    {
        uint32 const before = atkPl->GetHealth();
        atkPl->ModifyHealth(int32(heal));
        gain = int32((atkPl->GetHealth() > before) ? (atkPl->GetHealth() - before) : 0);
    }

    // 回血是静默改血，给一条节流提示（1.5 秒最多一条，期间累计），可在 conf 里关掉
    if (_leechFeedback)
    {
        uint32 sum = 0;
        {
            std::lock_guard<std::mutex> lock(_dataMutex);
            _leechLogSum[aguid] += uint32(gain > 0 ? gain : 0);
            uint32& last = _leechLogMs[aguid];
            uint32 const now = getMSTime();
            if (!last || now < last || (now - last) >= 1500)
            {
                sum = _leechLogSum[aguid];
                _leechLogSum[aguid] = 0;
                last = now ? now : 1;
            }
        }
        if (sum && atkPl->GetSession())
        {
            ChatHandler handler(atkPl->GetSession());
            handler.PSendSysMessage("|cff66ccff[神器]|r 攻击回血 +{}（伤害 {}%，词条 {} 级）",
                sum, slotPct, uint32(AffixLevel(aguid, ASC_AFFIX_LEECH)));
        }
    }

    return damage;
}


void AscArtifactMgr::Push(Player* player)
{
    if (!player || !player->GetSession())
        return;

    AscCharState const* state = GetState(player->GetGUID().GetCounter());
    if (!state)
        return;

    ChatHandler handler(player->GetSession());

    handler.SendSysMessage("ASCART~H~" + std::to_string(uint32(player->getClass()))
        + "~" + std::to_string(state->Ap)
        + "~" + std::to_string(Points(player))
        + "~" + std::to_string(Spent(player)));

    // 24 条词条：ASCART~S~<1..24>~<等级>（顺序与 CarriersFor / 客户端 Asc.AFFIX 一致）
    for (uint8 i = 0; i < ASC_AFFIX_COUNT; ++i)
        handler.SendSysMessage("ASCART~S~" + std::to_string(uint32(i + 1))
            + "~" + std::to_string(uint32(state->Affixes[i])));

    // 当前专精（战斗效果按它算）
    handler.SendSysMessage("ASCART~I~" + std::to_string(uint32(state->Spec)));

    /*
     * 词条 4「受到伤害」按 (护甲 × 角色) 分档：
     *   ASCART~D~<护甲0-3>~<角色0-3>~<该甲 4 个角色的满级值>
     * 客户端拿它做两件事：① 词条数值 = 当前角色那一档的满级值 / 5；② 其余三档画成"当前天赋不可选"。
     */
    {
        uint32 armor = 0, role = 0, maxOut[4] = { 0, 0, 0, 0 };
        DrInfo(player, armor, role, maxOut);
        handler.SendSysMessage("ASCART~D~" + std::to_string(armor) + "~" + std::to_string(role)
            + "~" + std::to_string(maxOut[0]) + "~" + std::to_string(maxOut[1])
            + "~" + std::to_string(maxOut[2]) + "~" + std::to_string(maxOut[3]));
    }

    // 左栏 20 个能力转化：ASCART~V~<20 个等级逗号分隔>（V = conversion，避开 H/S/I/N/E/Z）
    {
        std::string csv;
        for (uint8 i = 0; i < ASC_CONV_COUNT; ++i)
        {
            if (i)
                csv += ',';
            csv += std::to_string(uint32(state->Conv[i]));
        }
        handler.SendSysMessage("ASCART~V~" + csv);
    }

    // 右侧两个功能位：ASCART~F~<宠物+1>~<镜像分身>（0 = 没点数没解锁，1 = 已花 1 点）
    handler.SendSysMessage("ASCART~F~" + std::to_string(uint32(state->Func[ASC_FUNC_PET_ECHO]))
        + "~" + std::to_string(uint32(state->Func[ASC_FUNC_MIRROR])));

    // E = 等级内的能量进度（能量 / 升下一级要多少），满级时 need = 0
    uint32 const need = (state->Ap < ASC_AP_MAX)
        ? uint32(ASC_AP_BASE * std::pow(ASC_AP_RATE, double(state->Ap) - 1.0))
        : 0;

    handler.SendSysMessage("ASCART~E~" + std::to_string(state->Energy)
        + "~" + std::to_string(need));

    // Z = 一次推送结束，客户端收到它才整体生效
    handler.SendSysMessage("ASCART~Z");
}