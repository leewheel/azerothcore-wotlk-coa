/*
 * mod-asc-artifact —— 飞升神器成长系统（服务端权威侧）
 *
 * 设计要点：
 *   1. 左栏 20 格「能力转化」：5 属性 × 4 类型（近战攻强 / 远程攻强 / 法术强度 / 护甲值），
 *      每格 1 级：花 1 点直接吃满 50%；攻强/法强那 15 格里只能点 1 格，护甲那 5 格里只能点 1 格。
 *   2. 词条 24 条（23 条清单 + 技能目标），每条 0..5 级全解锁，任何职业自己挑 14 条点满（词条预算 70 点）。
 *      其中大部分复用 Spell.dbc 的载体光环（18000001..18000026），3 条纯 C++：
 *      攻击回血 +2%/级、每 10 秒回最大法力 2%/级、每 10 秒回最大生命 1%/级。
 *   3. 神器进度按 (角色, 职业, 专精) 分档存：只有角色当前职业 + 当前专精这一档能获得
 *      击杀能量（经验/等级）、能加点；换专精时载入对应专精自己的档位，其它职业/专精
 *      页面只能查看、不能加点。旧单行表 mod_asc_artifact_char 继续保留并镜像当前激活档。
 */

#ifndef _MOD_ASC_ARTIFACT_H_
#define _MOD_ASC_ARTIFACT_H_

#include "Player.h"
#include "SpellInfo.h"

#include <array>
#include <mutex>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

class Creature;
class AuraEffect;
class HealInfo;

constexpr uint8  ASC_SPEC_COUNT = 4;    // 一个职业最多 4 个专精（只用于天赋专精判定）
constexpr uint8  ASC_AFFIX_COUNT = 24;  // 23 条清单 + 技能目标，共 24 条自选词条
constexpr uint8  ASC_CONV_COUNT = 20;   // 左栏「能力转化」：5 属性 × 4 类型（近战/远程/法术/护甲）
constexpr uint8  ASC_CONV_ATK_SELECT   = 1;  // 前 15 格（攻强/法强）里只能选 1 格
constexpr uint8  ASC_CONV_ARMOR_SELECT = 1;  // 后 5 格（护甲）里只能选 1 格
constexpr uint8  ASC_CONV_MAX   = 1;    // 每个转化只有 1 级：点一下就吃满
constexpr uint8  ASC_CONV_PER_RANK   = 50;  // 攻强/法强：那 1 点直接给 50%
constexpr uint8  ASC_CONV_ARMOR_PER_RANK = 50;  // 护甲：那 1 点直接给 50%
constexpr uint8  ASC_AFFIX_MAX   = 5;    // 每条词条 0..5 级，不设人物等级门槛，5 级全解锁
constexpr uint8  ASC_AFFIX_POINTS = 70;  // 词条总预算 70 点（24 条各 5 级，任选 14 条点满），与转化分开算
constexpr uint8  ASC_AP_MAX     = 63;   // 神器等级上限 = 总点数 63（转化最多 2 + 功能位 2，其余全给词条，实际 59）
constexpr uint8  ASC_AP_MIN     = 1;

// 右侧「宠物+1」「镜像飞升」两个功能位：和词条一样当加点项，各 1 点解锁（左键加点、右键退点）
constexpr uint8  ASC_FUNC_COUNT = 2;
constexpr uint8  ASC_FUNC_MAX   = 1;    // 0 = 关，1 = 开
constexpr uint8  ASC_FUNC_PET_ECHO = 0; // 宠物镜像（宠物 +1）
constexpr uint8  ASC_FUNC_MIRROR   = 1; // 玩家镜像分身

// 能量 -> 等级曲线，与客户端 AscTraits.lua 的 ArtifactUI_AscConst 保持一致
constexpr uint32 ASC_AP_BASE = 150;
constexpr double ASC_AP_RATE = 1.05;

// 词条载体：Spell = 0 表示这一条在 C++ 里实现
struct AscCarrier
{
    uint32 Spell       = 0;
    uint8  Effect      = 0;
    int32  PerLevel    = 1;    // 每级给载体加多少（冷却给负数）
    int32  Base        = 0;    // 起步偏移，对齐 mod-skill-att 的 base_offset
};

// 词条下标（与 AscArtifactMgr.cpp 里的 CarriersFor 表、客户端 Asc.AFFIX 顺序一一对应）
constexpr uint8 ASC_AFFIX_TARGETS      = 0;    // 技能目标 +1/级，纯 C++（AllSpellScript 里补目标，半径 = 技能射程；1 级 = 打 2 个）
constexpr uint8 ASC_AFFIX_LEECH        = 1;    // 攻击回血，纯 C++，每级 +2%（满 5 级 10%）
constexpr uint8 ASC_AFFIX_DMG_TAKEN    = 3;    // 受到伤害 -%：按 (护甲类型 × 角色) 分档，见 AscArtifactMgr.cpp 的 kDrMax 表
constexpr uint8 ASC_AFFIX_MANA_REGEN   = 23;   // 每 10 秒回最大法力 2%/级，纯 C++（满 5 级 10%）
// 下面两条的载体是 SPELLMOD（只挂在 Player 的 m_spellMods 上，生物吃不到），
// 玩家镜像分身按等级自己算：冷却按比例缩短、AOE 判定半径按比例放大。
constexpr uint8 ASC_AFFIX_COOLDOWN    = 7;    // 冷却时间 -10%/级（满 5 级 -50%）
constexpr uint8 ASC_AFFIX_AOE_RADIUS  = 8;    // 群攻技能范围 +10%/级（满 5 级 +50%）
constexpr float ASC_AFFIX_COOLDOWN_PER   = 10.0f;
constexpr float ASC_AFFIX_AOE_RADIUS_PER = 10.0f;

// 纯 C++ 词条的每级增量（百分比）
constexpr float ASC_AFFIX_LEECH_PER  = 2.0f;
constexpr float ASC_AFFIX_MANA_PER   = 2.0f;
// 回复类词条的结算间隔
constexpr uint32 ASC_AFFIX_REGEN_INTERVAL = 10000;
// 回血要弹绿字，必须走 SMSG_SPELLHEALLOG，得有合法 SpellInfo——这里借 774（回春术）当日志壳子：
// 它是客户端 Spell.dbc 里一定存在的治疗法术，保证绿字能渲染出来。数值与它无关，我们只借它的名字与学派。
constexpr uint32 ASC_LEECH_LOG_SPELL = 774;

struct AscCharState
{
    uint32 Ap     = ASC_AP_MIN;
    uint32 Energy = 0;

    // 当前专精（1..4）：既决定加载哪一档神器进度，也用于镜像分身挑轮换表
    uint8  Spec   = 1;

    // 职业 ID（ChrClasses.dbc），载入时填
    uint8  ClassId = 0;

    // 左栏「能力转化」：20 格（15 攻强/法强 + 5 护甲），每组只能选 1 格，按专精分档、各自独立
    std::array<uint8, ASC_CONV_COUNT> Conv{};
    // 词条：24 条各自 0..5 级，按专精分档、各自独立（总词条预算 70 点）
    std::array<uint8, ASC_AFFIX_COUNT> Affixes{};
    // 右侧两个功能位：0 = 没加点点亮，1 = 已花 1 点解锁（左键加点 / 右键退点）
    std::array<uint8, ASC_FUNC_COUNT> Func{};
};

// 能力转化类型：属性的 5%/级 折算成对应强度
enum AscConvType : uint8
{
    ASC_CONV_MELEE_AP  = 0,   // 近战攻击强度
    ASC_CONV_RANGED_AP = 1,   // 远程攻击强度
    ASC_CONV_SPELL_POWER = 2, // 法术强度
    ASC_CONV_ARMOR       = 3  // 护甲值
};

class AscArtifactMgr
{
public:
    static AscArtifactMgr* instance();

    void LoadConfig();
    bool DebugGate() const { return _debugGate; }   // 临时诊断输出开关（AscArtifact.DebugGate）
    void Load(Player* player);
    void Unload(uint32 guid);
    void Save(Player* player);

    void Apply(Player* player);          // 把状态刷成光环
    // 把玩家身上的词条载体光环（含同数值）克隆给别的东西——玩家镜像分身用。
    // 词条数值不在 Spell.dbc 里，是 ApplyAffixes() 用 ChangeAmount 写进 AuraEffect 的，不搬就吃不到。
    // 技能目标 +1 是纯 C++ 词条，走 OnSpellBeforeEffects；攻击回血 / 回蓝走伤害钩子和 Update。
    // includeSpellMods=1 时连冷却 / 群攻范围那 2 条 SPELLMOD 载体一起挂（目标须是真 Player，
    // 有 m_spellMods 容器）；Creature 目标只能挂普通光环型词条。
    void SyncAffixCarriersTo(Player* player, Unit* target, bool includeSpellMods = false);

    // ---- 玩家镜像分身的「加点加成」继承 ----
    // 把分身 guid 映射到主人 guid：AffixLevel / LeechPercent / ConvApBonus 等按 guid 查表的
    // 地方就会自动读到主人的加点，纯 C++ 词条（技能目标 / 攻击回血）也随之生效。
    void RegisterMirror(Player* owner, Player* bot);
    void UnregisterMirror(Player* bot);
    // 这个 guid 是不是登记过的镜像分身（mod-asc-companion 造的假玩家）。
    // 分身不参与本模块的登录载入 / 逐拍刷新 / 复活重挂，避免主人那套词条光环在分身身上又走一遍。
    bool IsMirror(uint32 guid) const;
    // 每拍把整套加点加成刷到分身：21 条载体光环（含数值）、能力转化的法强/护甲、
    // 「每 10 秒回法力」结算、以及 2 条 SPELLMOD 载体（分身是真 Player，挂得上）。
    void SyncPerksTo(Player* owner, Player* bot, uint32 diff);
    void Push(Player* player);           // 推给插件（ASCART~ 行）
    void OnKill(Player* killer, Creature* victim);

    AscCharState* GetState(Player* player);
    AscCharState const* GetState(uint32 guid) const;

    uint32 Points(Player* player) const;      // 可用总点数（= 神器等级）
    uint32 Spent(Player* player) const;       // 已花
    uint32 Available(Player* player) const;   // 剩余
    uint8  CurrentSpec(Player* player) const; // 当前专精 1..4

    bool SetAp(Player* player, uint32 ap);
    bool AddEnergy(Player* player, uint32 energy);
    bool SetAffix(Player* player, uint8 affix, uint8 level);
    bool SetConv(Player* player, uint8 conv, uint8 rank);   // 左栏能力转化（1..20）
    bool SetFunc(Player* player, uint8 func, uint8 rank);   // 右侧功能位（1..2）：宠物+1 / 镜像飞升，各 1 点
    bool SetSpec(Player* player, uint8 spec);
    bool UpgradeAffix(Player* player, uint8 affix);
    void Reset(Player* player);

    uint8 AffixLevel(uint32 guid, uint8 affix) const;
    uint8 FuncRank(uint32 guid, uint8 func) const;
    static char const* FuncName(uint8 func);
    // 这个角色在神器界面里花过点没有（能力转化 / 词条 / 功能位任一 > 0 就算加过点）。
    bool  HasSpentPoints(uint32 guid) const;
    // 词条名与条数：给 GM 命令和排查用
    static uint8 AffixCount() { return ASC_AFFIX_COUNT; }
    static char const* AffixName(uint8 affix);
    // 词条 3「受到伤害 -%」的分档判定：
    //   armor 0..3 = 布甲/皮甲/锁甲/板甲（按身上穿的护甲件自动判），
    //   role  0..3 = 输出/支援/治疗/坦克（按当前专精页，专精 1..4 对应），
    //   maxOut[4]  = 该护甲下 4 个角色的满级百分比（客户端 AscART~D~ 就靠它画分档）
    void DrInfo(Player* player, uint32& armor, uint32& role, uint32* maxOut) const;
    uint8 ConvRank(uint32 guid, uint8 conv) const;
    uint8 ConvSelectedCount(uint32 guid, bool armorGroup) const;
    int32 LeechPercent(uint32 guid) const;

    // ---- 能力转化（属性按百分比折算成强度）----
    float ConvApBonus(Player* player, bool ranged) const;
    float ConvSpellPower(Player* player) const;
    float ConvArmor(Player* player) const;
    void  RefreshConvSpellPower(Player* player);
    void  RefreshConvArmor(Player* player);

    // ---- 战斗钩子 ----
    uint32 DealDamageHook(Unit* attacker, Unit* victim, uint32 damage, uint8 damageType);

    void   Update(Player* player, uint32 diff);   // 能力转化刷新 + 专精同步 + 词条回法力
    double EnergyRankMultiplier(Creature* victim) const;

    // 专精由天赋决定：返回 1..4；天赋一点没投返回 0（未定）
    uint8 TalentSpec(Player* player) const;
    void  TalentPoints(Player* player, uint32 (&out)[ASC_SPEC_COUNT]) const;
    void  SyncSpec(Player* player);

private:
    AscArtifactMgr() = default;

    void ApplyAffixes(Player* player, AscCharState const& state);
    void ApplyAffixRegen(Player* player, AscCharState const& state, uint32 diff);
    void WarnMissingCarrier(uint32 spellId);

    // ---- 按 (角色, 职业, 专精) 分档读写 ----
    bool  HasAnySpecRow(uint32 guid, uint8 classId) const;
    bool  LoadRow(uint32 guid, uint8 classId, uint8 spec, AscCharState& state) const;
    uint8 ResolveActiveSpec(Player* player, uint8 classId) const;
    void  SwitchSpec(Player* player, uint8 spec);
    bool  IsCurrentSpec(Player* player) const;

    //By leewheel 20261228 线程安全：MapUpdater 多 worker 线程并发跑 OnPlayerUpdate 时，所有共享 map 读写必须走窄临界区锁
    mutable std::mutex _dataMutex;
    std::unordered_map<uint32, AscCharState> _states;
    std::unordered_set<uint32> _warnedCarriers;

    std::unordered_map<uint32, uint32> _specTimer;
    std::unordered_map<uint32, uint8>  _drArmor;   // 上次记的护甲类型 + 1（0 = 还没记过），换了甲就重挂词条 3
    std::unordered_map<uint32, int32>  _convSpellPower;
    std::unordered_map<uint32, int32>  _convArmor;
    std::unordered_map<uint32, uint32> _affixRegenTimer; // 「每 10 秒回法力」的累加器
    std::unordered_map<uint32, uint32> _mirrors;         // 分身 guid -> 主人 guid（加点按主人算）
    std::unordered_map<uint32, uint32> _energyKillStamp; // 生物 guid -> 发能量的时刻（同一次击杀只发一次）
    uint32 PerkOwner(uint32 guid) const;                 // 有映射就返回主人 guid，否则原样返回
    std::unordered_map<uint32, uint32> _leechLogMs;      // 攻击回血提示节流
    std::unordered_map<uint32, uint32> _leechLogSum;     // 节流窗口内累计回血量
    bool _leechFeedback = true;                          // 攻击回血是否发提示（conf 可关）

    double _energyPerLevel = 0.0;
    std::array<double, 5> _rankMult{ 1.0, 3.0, 5.0, 4.0, 20.0 };
    bool   _enabled = true;
    bool   _debugGate = false;      // 临时诊断（ASC-TG2 / ASC-TG3 聊天黄字）是否输出，默认关
    bool   _loaded = false;
};

#define sAscArtifactMgr AscArtifactMgr::instance()

#endif
