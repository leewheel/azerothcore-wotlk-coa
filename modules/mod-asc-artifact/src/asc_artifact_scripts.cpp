/*
 * mod-asc-artifact —— 脚本注册
 *
 *   WorldScript   : 读配置
 *   PlayerScript  : 登录载入 + 应用 + 推送、登出清缓存、击杀给能量
 *   UnitScript    : 第一槽（攻击回血）在伤害落地前结算
 *   GlobalScript  : 放行我们载体法术的 SpellClassMask=0
 *   CommandScript : .asc 系列调试/加点命令
 */

#include "AscArtifactMgr.h"
#include "AscPetEcho.h"

#include "AllSpellScript.h"
#include "Chat.h"
#include "ChatCommand.h"
#include "CellImpl.h"
#include "CommandScript.h"
#include "Config.h"
#include "Creature.h"
#include "GameTime.h"
#include "GridNotifiersImpl.h"
#include "GlobalScript.h"
#include "LootMgr.h"
#include "ObjectAccessor.h"
#include "Optional.h"
#include "Opcodes.h"
#include "Player.h"
#include "PetDefines.h"
#include "ScriptMgr.h"
#include "ServerScript.h"
#include "Spell.h"
#include "TemporarySummon.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "UnitScript.h"
#include "WorldPacket.h"
#include "WorldSession.h"

#include <algorithm>
#include <mutex>
#include <optional>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

void AddSC_asc_artifact_object();   // asc_artifact_object.cpp

namespace
{
    // 「冷却时间」词条要额外给客户端补一条缩短后的冷却包：客户端算冷却只查它自己的
    // spellmod 表（SMSG_SET_PCT_SPELL_MODIFIER，按 SpellClassSet + 技能掩码索引），
    // 我们这条载体的掩码是 0，服务端一条 modifier 都发不出去，客户端就永远按 DBC 原值计时。
    // 施法那一刻（读条技能要到读条结束）服务端还没落冷却，所以先记下目标时长，
    // 后面每一拍拿服务端真实剩余对齐，落上了就处理掉，超时就丢弃。
    struct AscCdSync { uint32 spell = 0; uint32 want = 0; uint32 base = 0; uint32 expire = 0; };
    std::mutex g_ascCdSyncMutex;                                        // 多地图 worker 并发访问保护
    std::unordered_map<uint32, std::vector<AscCdSync>> g_ascCdSync;   // 玩家 guid -> 待对齐的技能

    // 把客户端显示/可用状态对齐到服务端真实剩余，并保证服务端不超过词条算出的目标值。
    // 返回 true 表示这条已经处理完，false 表示冷却还没落上，下一拍再试。
    bool AscSyncSpellCooldown(Player* player, uint32 spellId, uint32 want, uint32 clientBase)
    {
        if (!player || !spellId || !want)
            return true;

        uint32 left = player->GetSpellCooldownDelay(spellId);
        if (!left)
            return false;   // 冷却还没落上（读条中 / 施法被打断），等下一拍

        // 一、服务端这条要是比目标还长，直接砍到目标。
        //    负数走 SMSG_MODIFY_COOLDOWN，客户端 DelayCooldown 会把 m_time 和 m_categoryTime
        //    一起减掉，所以分类里同组技能也跟服务端一致，不会留「客户端能按、服务端不认」的缝。
        int32 serverDelta = 0;
        if (left > want)
        {
            serverDelta = -int32(left - want);
            player->ModifySpellCooldown(spellId, serverDelta);
            left = want;
        }

        // 二、客户端施法瞬间那条是按 DBC 原值起的（它没有我们的 spellmod，只能按原值算），
        //    上面那一步只补了服务端的差量，这里再补客户端还差的部分，数量级加起来刚好到 left。
        if (clientBase)
        {
            int32 const extra = int32(left) - int32(clientBase) - serverDelta;
            if (extra < 0)
            {
                WorldPacket data(SMSG_MODIFY_COOLDOWN, 4 + 8 + 4);
                data << uint32(spellId);
                data << player->GetGUID();
                data << extra;
                player->SendDirectMessage(&data);
            }
        }

        return true;
    }

    // 21 个飞升职业的 ChrClasses.dbc 职业 ID 与客户端职业 key 对照
    // （客户端 ASCART~H~ 下发的职业 ID 与此一致；加点请求里的目标职业页用 key 传来校验）。
    uint8 AscClassIdFromKey(std::string const& key)
    {
        static std::unordered_map<std::string, uint8> const kClassKeys = {
            { "necromancer", 23 }, { "pyromancer", 24 }, { "cultist", 25 },
            { "starcaller", 26 }, { "suncleric", 27 }, { "tinker", 28 },
            { "runemaster", 32 }, { "primalist", 31 }, { "reaper", 30 },
            { "prophet", 29 }, { "chronomancer", 22 }, { "bloodmage", 20 },
            { "guardian", 18 }, { "stormbringer", 16 }, { "felsworn", 14 },
            { "barbarian", 12 }, { "witchdoctor", 13 }, { "witchhunter", 15 },
            { "knightofxoroth", 17 }, { "templar", 19 }, { "ranger", 21 },
        };
        auto it = kClassKeys.find(key);
        return it == kClassKeys.end() ? uint8(0) : it->second;
    }

    // 客户端加点请求校验：请求携带的目标职业页 key / 目标专精必须等于
    // “本角色当前职业 + 当前激活专精”（当前角色唯一能获得经验与加点的神器）。
    // 旧客户端不带这两个参数时按当前激活档处理（仍然只会落在激活档上）。
    bool CheckArtifactTarget(ChatHandler* handler, Player* player,
        Optional<std::string> const& key, Optional<uint32> spec)
    {
        if (!handler || !player)
            return false;
        if (!key && !spec)
            return true;

        if (key)
        {
            uint8 const wantClass = AscClassIdFromKey(*key);
            if (!wantClass || wantClass != uint8(player->getClass()))
            {
                handler->SendSysMessage("|cffff9966神器|r 只能对本角色职业的神器加点；别的职业只能查看。");
                return false;
            }
        }

        if (spec)
        {
            bool const isAdmin = handler->GetSession()
                && handler->GetSession()->GetSecurity() >= SEC_ADMINISTRATOR;
            AscCharState const* state = sAscArtifactMgr->GetState(player);
            uint8 const curSpec = state ? state->Spec : uint8(1);
            uint8 const talentSpec = sAscArtifactMgr->TalentSpec(player);

            if (*spec != curSpec || (!isAdmin && talentSpec && talentSpec != curSpec))
            {
                handler->SendSysMessage("|cffff9966神器|r 只能对当前角色当前专精的神器加点；其它专精只能查看。");
                return false;
            }
        }

        return true;
    }
}

class AscArtifactWorldScript : public WorldScript
{
public:
    AscArtifactWorldScript() : WorldScript("AscArtifactWorldScript") { }

    void OnAfterConfigLoad(bool /*reload*/) override
    {
        sAscArtifactMgr->LoadConfig();
        sAscPetEcho->LoadConfig();
    }

};

class AscArtifactPlayerScript : public PlayerScript
{
public:
    AscArtifactPlayerScript() : PlayerScript("AscArtifactPlayerScript") { }

    void OnPlayerLogin(Player* player) override
    {
        // 镜像分身（mod-asc-companion 造的假玩家）不参与神器存档载入
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;

        sAscArtifactMgr->Load(player);
    }

    void OnPlayerLogout(Player* player) override
    {
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;

        sAscPetEcho->OnPlayerLogout(player);
        sAscArtifactMgr->Unload(player->GetGUID().GetCounter());
        { std::lock_guard<std::mutex> lock(g_ascCdSyncMutex); g_ascCdSync.erase(player->GetGUID().GetCounter()); }
    }

    // 分身的召唤物（发条助手 60070 之类）走 SPELL_EFFECT_SUMMON_PET，核心在
    // Guardian::InitStatsForLevel 里按职业猜 petType，猜不出来就刷红字
    //   "Unknown type pet 60070 is summoned by player class 28"
    // 因为那串白名单只有 术士/萨满/DK/法师/猎人，CoA 第 28 号工匠职业不在里面。
    // 核心专门留了这个钩子用来覆盖判定：判不出来的一律按守护宠物（SUMMON_PET）处理。
    void OnPlayerBeforeGuardianInitStatsForLevel(Player* /*player*/, Guardian* /*guardian*/,
                                                 CreatureTemplate const* /*cinfo*/, PetType& petType) override
    {
        if (petType == MAX_PET_TYPE)
            petType = SUMMON_PET;      // 否则走 default 分支还会再打一条红字
    }

    void OnPlayerCreatureKill(Player* player, Creature* killed) override
    {
        // 分身打死的怪由 mod-asc-companion 自己记档（它会把能量算到主人头上），这里不重复结算
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;

        sAscArtifactMgr->OnKill(player, killed);
    }

    // 能力转化的法强/护甲刷新 + 专精同步 + 词条回法力都在这里走
    void OnPlayerUpdate(Player* player, uint32 diff) override
    {
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;

        sAscArtifactMgr->Update(player, diff);
        sAscPetEcho->Update(player, diff);

        // 冷却词条：之前施法记下的待对齐项，这里拿服务端真实剩余补发给客户端
        uint32 const guid = player->GetGUID().GetCounter();
        std::vector<AscCdSync> work;
        {
            std::lock_guard<std::mutex> lock(g_ascCdSyncMutex);
            auto it = g_ascCdSync.find(guid);
            if (it != g_ascCdSync.end())
            {
                work.swap(it->second);
                g_ascCdSync.erase(it);
            }
        }
        if (!work.empty())
        {
            uint32 const now = uint32(GameTime::GetGameTimeMS().count());
            std::vector<AscCdSync> keep;
            for (size_t i = 0; i < work.size(); ++i)
            {
                AscCdSync const& e = work[i];
                bool const done = (now > e.expire) || AscSyncSpellCooldown(player, e.spell, e.want, e.base);
                if (!done)
                    keep.push_back(e);
            }
            if (!keep.empty())
            {
                std::lock_guard<std::mutex> lock(g_ascCdSyncMutex);
                auto& cur = g_ascCdSync[guid];
                cur.insert(cur.end(), keep.begin(), keep.end());
            }
        }
    }

    // 左栏「能力转化」的近战 / 远程攻强：钩子给的是 float&，直接按属性百分比加进去，
    // 属性一变（换装、buff、药剂）引擎本来就会重算攻强，所以这里不需要额外缓存。
    void OnPlayerAfterUpdateAttackPowerAndDamage(Player* player, float& /*level*/,
        float& /*base_attPower*/, float& attPowerMod, float& /*attPowerMultiplier*/, bool ranged) override
    {
        if (!player)
            return;

        // 分身也吃这一份：ConvApBonus 内部会把分身 guid 解析成主人 guid。
        // 分身属性与主人同步，按主人那份加点算出来的百分比加成直接加进它的攻强即可。
        float const bonus = sAscArtifactMgr->ConvApBonus(player, ranged);
        if (bonus > 0.0f)
            attPowerMod += bonus;
    }

    // 死亡会把被动光环摘掉，复活后按存档重挂一遍，避免效果静默消失。
    void OnPlayerResurrect(Player* player, float /*restorePercent*/, bool& /*applySickness*/) override
    {
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;

        sAscArtifactMgr->Apply(player);
    }
};

class AscArtifactUnitScript : public UnitScript
{
public:
    AscArtifactUnitScript() : UnitScript("AscArtifactUnitScript") { }

    // 所有伤害进出都走这里：出手侧乘「锋锐 / 持续 / 处决 / 战意 / 共鸣 / 削弱 / 反震 + 进项偷取」，
    // 受击侧算「铁壁减伤 / 壁垒护盾 / 血铠回血 / 反震窗口 / 反弹」。具体数值全在 mgr 里。
    uint32 DealDamage(Unit* attacker, Unit* victim, uint32 damage, DamageEffectType damageType,
        std::optional<uint32>* /*scriptHealthLeechDamage*/) override
    {
        return sAscArtifactMgr->DealDamageHook(attacker, victim, damage, uint8(damageType));
    }

};

class AscArtifactAllSpellScript : public AllSpellScript
{
public:
    AscArtifactAllSpellScript() : AllSpellScript("AscArtifactAllSpellScript") { }

    // 词条「技能目标 +1/级」：效果结算前，把本来只打一个单位的敌方技能补上额外目标。
    // 半径用技能自身射程（已含「群攻技能范围」词条的 SPELLMOD_RADIUS），
    // 不用原版链式的“每跳距离 × 目标数”，所以 5 级也不会跳到射程外的怪。
    void OnSpellBeforeEffects(Spell* spell, Unit* caster, SpellInfo const* spellInfo) override
    {
        if (!spell || !caster || !spellInfo || !caster->IsAlive())
            return;

        // 谁身上有这条词条：玩家本人，或者「玩家镜像分身」（分身的词条跟着主人走）
        Player* affixOwner = caster->IsPlayer() ? caster->ToPlayer() : EchoMirrorOwner(caster);
        if (!affixOwner)
            return;

        uint8 rank = sAscArtifactMgr->AffixLevel(affixOwner->GetGUID().GetCounter(), ASC_AFFIX_TARGETS);
        if (!rank)
            return;

        // “复制施法”路径正在给别的目标补放同一技能，内层施法不要再补（防重入/无限扩散）
        if (_copying)
            return;

        if (spellInfo->IsPassive())
        {
            DbgOnce(caster, spellInfo->Id, 2);
            return;
        }

        // EffectChainTarget > 1 才是真链式（含主目标），交给原版；
        // = 1 只表示“就一个目标”，等于单体，照样补
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
            if (spellInfo->Effects[i].ChainTarget > 1)
            {
                DbgOnce(caster, spellInfo->Id, 4);
                return;
            }

        // 不再按 MaxAffectedTargets 判断群攻：很多单体技能的 DBC 里这个值被填成 8 甚至更大，
        // 真正决定“是不是单体”的是效果有没有指向被选中的那个单位（下面的 effectMask）

        Unit* primary = spell->GetOriginalTarget();
        if (!primary || primary == caster || !primary->IsAlive() || !caster->IsValidAttackTarget(primary))
        {
            DbgOnce(caster, spellInfo->Id, 5);
            return;
        }

        // 敌方效果，且 TargetA / TargetB 任一“指向被选中单位”就算；
        // 不再因为触发性而跳过（旧版 JUMP_TARGETS 对触发法术同样生效）
        uint32 effectMask = 0;
        for (uint8 i = 0; i < MAX_SPELL_EFFECTS; ++i)
        {
            SpellEffectInfo const& eff = spellInfo->Effects[i];
            if (!eff.IsEffect() || spellInfo->IsPositiveEffect(i))
                continue;

            auto aimedAtTarget = [](SpellImplicitTargetInfo const& t)
            {
                return t.GetObjectType() == TARGET_OBJECT_TYPE_UNIT
                       && t.GetReferenceType() == TARGET_REFERENCE_TYPE_TARGET;
            };

            if (!aimedAtTarget(eff.TargetA) && !aimedAtTarget(eff.TargetB))
                continue;

            effectMask |= 1u << i;
        }
        // 半径 = 技能自身射程（GetMaxRange 内部已套 SPELLMOD_RANGE），再叠加「群攻技能范围」词条。
        // 硬性封顶：有些自定义技能的 RangeEntry 填得很离谱（几百码），不封顶等于全图吸怪。
        float radius = spellInfo->GetMaxRange(false, caster, spell);
        if (Player* modOwner = caster->GetSpellModOwner())
            modOwner->ApplySpellMod(spellInfo->Id, SPELLMOD_RADIUS, radius, spell);
        radius = std::max(radius, 10.0f);
        if (radius > ASC_PICKUP_MAX)
        {
            DbgRadiusOnce(caster, spellInfo->Id, radius);   // 只对“异常大”的技能报一次，看看是谁
            radius = ASC_PICKUP_MAX;
        }

        std::list<Unit*> nearby;
        Acore::AnyUnfriendlyUnitInObjectRangeCheck check(caster, caster, radius);
        Acore::UnitListSearcher<Acore::AnyUnfriendlyUnitInObjectRangeCheck> searcher(caster, nearby, check);
        Cell::VisitObjects(caster, searcher, radius);

        nearby.sort([caster](Unit* a, Unit* b) { return caster->GetDistance(a) < caster->GetDistance(b); });

        // 两套补位方式共用的候选判定：对面、活着、半径内、正面 90°（±45°）、有视线
        auto eligible = [&](Unit* unit) -> bool
        {
            if (!unit || unit == primary || unit == caster)
                return false;
            if (!unit->IsAlive() || caster->IsFriendlyTo(unit) || !caster->IsValidAttackTarget(unit))
                return false;
            if (caster->GetExactDist2d(unit) > radius)
                return false;
            if (!caster->HasInArc(static_cast<float>(M_PI / 2.0f), unit))
                return false;
            if (!caster->IsWithinLOSInMap(unit))
                return false;
            return true;
        };

        // A. 有“指向被选中单位”的敌方效果：直接塞进本次施法的目标列表，
        //    一次施法、一次命中间隔、一套 spell_go，最贴近原版。
        if (effectMask)
        {
            uint8 added = 0;
            for (Unit* unit : nearby)
            {
                if (added >= rank)
                    break;
                if (!eligible(unit))
                    continue;
                spell->AddUnitTargetForScript(unit, effectMask, false, false);
                ++added;
            }
            if (!added)
                DbgOnce(caster, spellInfo->Id, nearby.empty() ? 9 : 10);
            return;
        }

        // 镜像分身只走 A 路径：B 是“对同一个技能重复施法”，生物连放群攻会白多算一轮伤害，
        // 而且分身本来就在自己的循环里会再放。所以生物施法一律不走 B。
        if (!caster->IsPlayer())
            return;

        // B. 没有直击效果（点地 / 射线 / 特殊结算）：按参考脚本的做法，
        //    对每个额外目标用触发性施法把同一个技能再放一遍（各自独立结算）。
        //    内层施法会再次进到这里，靠 _copying 挡重入。

        Player* modOwner = caster->GetSpellModOwner();
        _copying = true;
        // 让内层技能各自取自己的 spellmod（外层此刻还不能持有，否则内层会被顶掉）
        if (modOwner)
            modOwner->SetSpellModTakingSpell(spell, false);

        uint8 copied = 0;
        for (Unit* unit : nearby)
        {
            if (copied >= rank)
                break;
            if (!eligible(unit))
                continue;
            // 用施法者自己放（镜像分身是生物，用 Unit::CastSpell），玩家的行为与以前一致
            caster->CastSpell(unit, spellInfo->Id, true);
            ++copied;
        }
        if (modOwner)
            modOwner->SetSpellModTakingSpell(spell, true);
        _copying = false;

        if (!copied)
            DbgOnce(caster, spellInfo->Id, nearby.empty() ? 9 : 10);
    }

    // 词条「冷却时间」：核心侧已经按 -10%/级 砍过冷却了（SPELLMOD_COOLDOWN），
    // 但客户端算冷却只查它自己那张 spellmod 表，我们载体掩码是 0，服务端一位都发不出去，
    // 客户端就按 DBC 原值计时（面板「1 分钟冷却 / 剩余 56 秒」、按钮要等满）。
    // 施法这一刻服务端还没落冷却，先记下目标时长，下一拍在 OnPlayerUpdate 里对齐。
    void OnSpellCast(Spell* spell, Unit* caster, SpellInfo const* spellInfo, bool /*skipCheck*/) override
    {
        if (!spell || !caster || !spellInfo || !caster->IsPlayer())
            return;
        if (!spellInfo->RecoveryTime && !spellInfo->CategoryRecoveryTime)
            return;
        if (spell->IsTriggered() || spell->m_CastItem)
            return;
        if (spellInfo->IsPassive() || spellInfo->IsCooldownStartedOnEvent() || spellInfo->MaxCharges)
            return;

        Player* player = caster->ToPlayer();
        if (sAscArtifactMgr->IsMirror(player->GetGUID().GetCounter()))
            return;   // 分身（mod-asc-companion）没有真实会话，不发包，也不吃主人词条

        uint8 const level = sAscArtifactMgr->AffixLevel(player->GetGUID().GetCounter(), ASC_AFFIX_COOLDOWN);
        if (!level)
            return;

        // 跟核心 Player::AddSpellAndCategoryCooldowns 的口径完全一致：rec / cat 各自按 PCT 缩，
        // 然后用 rec ? rec : cat —— 充能这种 rec=1ms 缩成 0 的，最终冷却用的就是分类冷却。
        int32 const pct    = 100 - int32(level) * int32(ASC_AFFIX_COOLDOWN_PER);
        uint32 const recM  = uint32(int64(spellInfo->RecoveryTime) * int64(pct) / 100);
        uint32 const catM  = uint32(int64(spellInfo->CategoryRecoveryTime) * int64(pct) / 100);
        uint32 const want  = recM ? recM : catM;
        if (!want)
            return;

        // 客户端施法瞬间自己算出来的那条时长（它没有我们的 spellmod，只能按 DBC 原值）
        uint32 const clientBase = std::max(spellInfo->RecoveryTime, spellInfo->CategoryRecoveryTime);

        // 30 秒内一定落得上冷却（读条最长也就几秒），超过就当作施法被打断，直接丢弃
        uint32 const expire = uint32(GameTime::GetGameTimeMS().count()) + 30000;
        {
            std::lock_guard<std::mutex> lock(g_ascCdSyncMutex);
            auto& pending = g_ascCdSync[player->GetGUID().GetCounter()];
            if (pending.size() >= 16)   // 一拍的施法最多记 16 条，多了丢最老的，防极端情况堆积
                pending.erase(pending.begin());
            pending.push_back({ spellInfo->Id, want, clientBase, expire });
        }
    }

private:
    // 多目标补位的拾取半径上限（码）。原版单体技能最大射程 45 左右，超过这个数说明
    // RangeEntry 本身异常（自定义技能填了几百码），不封顶就等于全图吸怪。
    static constexpr float ASC_PICKUP_MAX = 40.0f;

    // 生物形态的"克隆玩家"识别：造型靠 SPELL_AURA_CLONE_CASTER（45204）克隆施法者，
    // 主人就是那个玩家。宠物镜像没有这条光环，不算，避免宠物技能吃到玩家词条。
    // （老的 Creature 版玩家镜像已删除；新分身是真 Player，走上面 IsPlayer() 那条分支。）
    static Player* EchoMirrorOwner(Unit* caster)
    {
        if (!caster || caster->IsPlayer())
            return nullptr;

        Creature* echo = caster->ToCreature();
        if (!echo || !echo->HasAura(45204) || !echo->IsSummon())
            return nullptr;

        TempSummon* summon = echo->ToTempSummon();
        if (!summon)
            return nullptr;

        Unit* owner = summon->GetSummonerUnit();
        if (!owner || !owner->IsPlayer())
            return nullptr;

        return owner->ToPlayer();
    }

    // “复制施法”路径的重入锁（World 单线程，一个 bool 够用）
    bool _copying = false;

    // 临时诊断：同一角色、同一技能只报一次（ASC-TG2 code=.. spell=..），定位完删除。
    std::unordered_set<uint64> _dbgSeen;
    std::unordered_set<uint64> _dbgRadiusSeen;

    void DbgOnce(Unit* caster, uint32 spellId, uint32 code)
    {
        if (!sAscArtifactMgr->DebugGate())   // 默认关：AscArtifact.DebugGate=1 才刷
            return;

        Player* player = caster ? caster->ToPlayer() : nullptr;
        if (!player || !player->GetSession())
            return;
        uint64 key = (uint64(player->GetGUID().GetCounter()) << 32) | uint64(spellId);
        if (!_dbgSeen.insert(key).second)
            return;
        ChatHandler handler(player->GetSession());
        std::string msg = "ASC-TG2 code=" + std::to_string(code) + " spell=" + std::to_string(spellId);
        handler.PSendSysMessage(msg);
    }

    // 只在半径被上限截断时报一次：ASC-TG3 spell=.. raw=.. clamp=..
    void DbgRadiusOnce(Unit* caster, uint32 spellId, float rawRadius)
    {
        if (!sAscArtifactMgr->DebugGate())
            return;

        Player* player = caster ? caster->ToPlayer() : nullptr;
        if (!player || !player->GetSession())
            return;
        uint64 key = (uint64(player->GetGUID().GetCounter()) << 32) | uint64(spellId);
        if (!_dbgRadiusSeen.insert(key).second)
            return;
        ChatHandler handler(player->GetSession());
        std::string msg = "ASC-TG3 spell=" + std::to_string(spellId) + " raw="
            + std::to_string(uint32(rawRadius)) + " clamp=" + std::to_string(uint32(ASC_PICKUP_MAX));
        handler.PSendSysMessage(msg);
    }
};

class AscArtifactGlobalScript : public GlobalScript
{
public:
    AscArtifactGlobalScript()
        : GlobalScript("AscArtifactGlobalScript", { GLOBALHOOK_ON_IS_AFFECTED_BY_SPELL_MOD_CHECK }) { }

    bool OnIsAffectedBySpellModCheck(SpellInfo const* /*affectSpell*/, SpellInfo const* /*checkSpell*/,
        SpellModifier const* mod) override
    {
        // 返回 false 表示“这条 modifier 照常应用”，绕过 SpellInfo 的家族/掩码判定。
        // 只放行我们自己的载体 id，其它模块的 modifier 仍走原规则。
        switch (mod->spellId)
        {
            case 18000001:  // 冷却
            case 18000002:  // 群攻范围
            case 18000003:  // 技能目标
            case 18000004:  // 近战攻速
            case 18000005:  // 远程攻速
            case 18000006:  // 所有伤害 %
            case 18000007:  // 受到伤害 %
            case 18000008:  // 法术施法速度
            case 18000009:  // 近战攻击强度 %
            case 18000010:  // 远程攻击强度 %
            case 18000011:  // 护甲 %
            case 18000012:  // 法术穿透
            case 18000013:  // 百分比暴击（aura 290，旧组合评级行已改作此用）
            case 18000014:  // 已停用：每 10 秒能量（词条删除，行保留）
            case 18000015:  // 已停用：每 10 秒怒气
            case 18000016:  // 已停用：每 10 秒符文能量
            case 18000017:  // 命中等级
            case 18000018:  // 暴击率
            case 18000019:  // 防御
            case 18000020:  // 躲闪
            case 18000021:  // 招架
            case 18000022:  // 格挡
            case 18000023:  // 韧性
            case 18000024:  // 精准
            case 18000025:  // 护甲穿透
            case 18000026:  // 法术急速等级
                return false;
            default:
                return true;
        }
    }
};

class AscArtifactCommandScript : public CommandScript
{
public:
    AscArtifactCommandScript() : CommandScript("AscArtifactCommandScript") { }

    Acore::ChatCommands::ChatCommandTable GetCommands() const override
    {
        static Acore::ChatCommands::ChatCommandTable rootTable =
        {
            { "ap",        HandleSetAp,      SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "addenergy", HandleAddEnergy,  SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "slot",      HandleSetSlot,    SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "conv",      HandleSetConv,    SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "func",      HandleSetFunc,    SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "up",        HandleUpSlot,     SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "show",      HandleShow,       SEC_PLAYER,        Acore::ChatCommands::Console::No },
            // 客户端插件专用（走 AzerothCore 插件命令通道，玩家权限即可）
            { "iconv",     HandleClientConv, SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "islot",     HandleClientSlot, SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "ifunc",     HandleClientFunc, SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "ispec",     HandleClientSpec, SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "sync",      HandleSync,       SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "diag",      HandleDiag,       SEC_PLAYER,        Acore::ChatCommands::Console::No },
            { "reset",     HandleReset,      SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
            { "reload",    HandleReload,     SEC_ADMINISTRATOR, Acore::ChatCommands::Console::No },
        };
        static Acore::ChatCommands::ChatCommandTable commandTable =
        {
            { "asc", rootTable },
            { "ascartifact", rootTable },
        };
        return commandTable;
    }

    // ---- GM 调试命令 ----------------------------------------------------

    static bool HandleSetAp(ChatHandler* handler, uint32 ap)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!sAscArtifactMgr->SetAp(player, ap))
        {
            handler->SendSysMessage("mod-asc-artifact: 神器等级设置失败（已花点数超过目标等级，或数值越界）。");
            return true;
        }

        handler->PSendSysMessage("mod-asc-artifact: 神器等级 -> {}。", ap);
        return true;
    }

    static bool HandleAddEnergy(ChatHandler* handler, uint32 energy)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        sAscArtifactMgr->AddEnergy(player, energy);
        handler->PSendSysMessage("mod-asc-artifact: 增加 {} 点能量，当前等级 {}。",
            energy, sAscArtifactMgr->Points(player));
        return true;
    }

    // 词条槽：给绝对值等级（0..5）
    static bool HandleSetSlot(ChatHandler* handler, uint32 affix, uint32 level)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!affix || affix > ASC_AFFIX_COUNT || level > ASC_AFFIX_MAX)
        {
            handler->PSendSysMessage("mod-asc-artifact: 词条编号 1..{}，等级 0..{}。",
                uint32(ASC_AFFIX_COUNT), uint32(ASC_AFFIX_MAX));
            return true;
        }

        if (!sAscArtifactMgr->SetAffix(player, uint8(affix - 1), uint8(level)))
        {
            handler->SendSysMessage("mod-asc-artifact: 词条设置失败（等级 0..5，且不能超过剩余点数）。");
            return true;
        }

        handler->PSendSysMessage("mod-asc-artifact: 词条 {}（{}）-> {} 级。",
            affix, AscArtifactMgr::AffixName(uint8(affix - 1)), level);
        return true;
    }

    // 左栏能力转化：格 1..20、等级 0..1（1 点 = 50%；攻强/法强 15 格选 1，护甲 5 格选 1）
    static bool HandleSetConv(ChatHandler* handler, uint32 conv, uint32 rank)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!conv || conv > ASC_CONV_COUNT || rank > ASC_CONV_MAX)
        {
            handler->PSendSysMessage("mod-asc-artifact: 能力转化编号 1..{}，等级 0..{}。",
                uint32(ASC_CONV_COUNT), uint32(ASC_CONV_MAX));
            return true;
        }

        if (!sAscArtifactMgr->SetConv(player, uint8(conv - 1), uint8(rank)))
        {
            handler->SendSysMessage("mod-asc-artifact: 能力转化设置失败（攻强/法强 1..15 选 1 格、护甲 16..20 选 1 格，且不能超过剩余点数）。");
            return true;
        }

        handler->PSendSysMessage("mod-asc-artifact: 能力转化 {} -> {} 级。", conv, rank);
        return true;
    }

    // 右侧功能位：1 宠物+1 / 2 镜像分身，等级 0 或 1
    static bool HandleSetFunc(ChatHandler* handler, uint32 func, uint32 rank)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!func || func > ASC_FUNC_COUNT || rank > ASC_FUNC_MAX)
        {
            handler->PSendSysMessage("mod-asc-artifact: 功能位编号 1..{}，等级 0..1。", uint32(ASC_FUNC_COUNT));
            return true;
        }

        if (!sAscArtifactMgr->SetFunc(player, uint8(func - 1), uint8(rank)))
        {
            handler->SendSysMessage("mod-asc-artifact: 功能位设置失败（点数不足）。");
            return true;
        }

        handler->PSendSysMessage("mod-asc-artifact: 功能位 {}（{}）-> {}。",
            func, AscArtifactMgr::FuncName(uint8(func - 1)), rank ? "开" : "关");
        return true;
    }

    // 词条槽 +1 级
    static bool HandleUpSlot(ChatHandler* handler, uint32 affix)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!affix || affix > ASC_AFFIX_COUNT)
        {
            handler->PSendSysMessage("mod-asc-artifact: 词条编号 1..{}。", uint32(ASC_AFFIX_COUNT));
            return true;
        }

        if (!sAscArtifactMgr->UpgradeAffix(player, uint8(affix - 1)))
        {
            handler->SendSysMessage("mod-asc-artifact: 无法升级该词条（已满级 / 点数不足）。");
            return true;
        }

        handler->PSendSysMessage("mod-asc-artifact: 词条 {}（{}）升级成功，剩余点数 {}。",
            affix, AscArtifactMgr::AffixName(uint8(affix - 1)), sAscArtifactMgr->Available(player));
        return true;
    }

    static bool HandleShow(ChatHandler* handler)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        sAscArtifactMgr->Push(player);

        handler->PSendSysMessage("mod-asc-artifact: 神器等级 {}，总点数 {}，已花 {}，剩余 {}。",
            sAscArtifactMgr->Points(player), sAscArtifactMgr->Points(player),
            sAscArtifactMgr->Spent(player), sAscArtifactMgr->Available(player));
        return true;
    }

    // ---- 客户端插件专用（点一下就发一条，全部幂等）--------------------

    // 能力转化：带了等级就按绝对值设，没带就 +1 级
    // 末尾两个可选参数 [key] [spec] = 客户端当前页面（职业 key 与专精序号），用于服务端校验
    static bool HandleClientConv(ChatHandler* handler, uint32 conv, Optional<uint32> rank,
        Optional<std::string> key, Optional<uint32> spec)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!CheckArtifactTarget(handler, player, key, spec))
            return true;

        if (!conv || conv > ASC_CONV_COUNT)
        {
            handler->PSendSysMessage("mod-asc-artifact: 能力转化编号 1..{}。", uint32(ASC_CONV_COUNT));
            return true;
        }

        uint32 const target = rank
            ? std::min<uint32>(*rank, ASC_CONV_MAX)
            : uint32(std::min<uint32>(sAscArtifactMgr->ConvRank(player->GetGUID().GetCounter(), uint8(conv - 1)) + 1, ASC_CONV_MAX));

        if (!sAscArtifactMgr->SetConv(player, uint8(conv - 1), uint8(target)))
            handler->PSendSysMessage("mod-asc-artifact: 能力转化 {} 设成 {} 级失败（点数不足，或本组已经选了别的格）。", conv, target);
        return true;
    }

    // 词条槽：带了等级就按绝对值设（幂等），没带就 +1 级
    // 末尾两个可选参数 [key] [spec] = 客户端当前页面（职业 key 与专精序号）
    static bool HandleClientSlot(ChatHandler* handler, uint32 affix, Optional<uint32> level,
        Optional<std::string> key, Optional<uint32> spec)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!CheckArtifactTarget(handler, player, key, spec))
            return true;

        if (!affix || affix > ASC_AFFIX_COUNT)
        {
            handler->PSendSysMessage("mod-asc-artifact: 词条编号 1..{}。", uint32(ASC_AFFIX_COUNT));
            return true;
        }

        bool ok;
        if (level)
            ok = sAscArtifactMgr->SetAffix(player, uint8(affix - 1), uint8(std::min<uint32>(*level, ASC_AFFIX_MAX)));
        else
            ok = sAscArtifactMgr->UpgradeAffix(player, uint8(affix - 1));

        if (!ok)
            handler->PSendSysMessage("mod-asc-artifact: 词条 {} 设置失败（已满级 / 点数不足）。", affix);

        return true;
    }

    // 功能位：带了开关就按绝对值设，没带就在 0/1 之间翻转
    // 末尾两个可选参数 [key] [spec] = 客户端当前页面（职业 key 与专精序号）
    static bool HandleClientFunc(ChatHandler* handler, uint32 func, Optional<uint32> rank,
        Optional<std::string> key, Optional<uint32> spec)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!CheckArtifactTarget(handler, player, key, spec))
            return true;

        if (!func || func > ASC_FUNC_COUNT)
        {
            handler->PSendSysMessage("mod-asc-artifact: 功能位编号 1..{}。", uint32(ASC_FUNC_COUNT));
            return true;
        }

        uint8 const guidRank = sAscArtifactMgr->FuncRank(player->GetGUID().GetCounter(), uint8(func - 1));
        uint32 const target = rank
            ? std::min<uint32>(*rank, ASC_FUNC_MAX)
            : (guidRank ? 0 : 1);

        if (!sAscArtifactMgr->SetFunc(player, uint8(func - 1), uint8(target)))
            handler->PSendSysMessage("mod-asc-artifact: 功能位 {} 设成 {} 失败（点数不足）。", func, target);

        return true;
    }

    // 切专精（1..4），只决定插件画哪一页 + 天赋专精判定
    static bool HandleClientSpec(ChatHandler* handler, uint32 spec)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        if (!spec || spec > ASC_SPEC_COUNT)
        {
            handler->PSendSysMessage("mod-asc-artifact: 专精只能是 1..{}。", uint32(ASC_SPEC_COUNT));
            return true;
        }

        if (!sAscArtifactMgr->SetSpec(player, uint8(spec)))
        {
            handler->SendSysMessage("|cffff9966神器|r 只能切换为当前天赋对应的专精（或天赋未投点时切换专精）。");
            return true;
        }
        return true;
    }

    static bool HandleSync(ChatHandler* handler)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        sAscArtifactMgr->Push(player);
        return true;
    }

    static bool HandleDiag(ChatHandler* handler)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        uint32 const guid = player->GetGUID().GetCounter();

        uint32 affixLevels = 0;
        for (uint8 i = 0; i < ASC_AFFIX_COUNT; ++i)
            affixLevels += sAscArtifactMgr->AffixLevel(guid, i);

        handler->PSendSysMessage("mod-asc-artifact: 等级 {}　总点数 {}　已花 {}　剩余 {}　词条等级合计 {}　转化已选 {} 格　TalentSpec={}　state.Spec={}",
            sAscArtifactMgr->Points(player), sAscArtifactMgr->Points(player),
            sAscArtifactMgr->Spent(player), sAscArtifactMgr->Available(player),
            affixLevels,
            uint32(sAscArtifactMgr->ConvSelectedCount(guid, true) + sAscArtifactMgr->ConvSelectedCount(guid, false)),
            uint32(sAscArtifactMgr->TalentSpec(player)),
            uint32(sAscArtifactMgr->CurrentSpec(player)));
        return true;
    }

    static bool HandleReset(ChatHandler* handler)
    {
        Player* player = Target(handler);
        if (!player)
            return false;

        sAscArtifactMgr->Reset(player);
        handler->SendSysMessage("mod-asc-artifact: 已清空当前专精档位的转化、词条与功能位（其它专精档保留）。");
        return true;
    }

    static bool HandleReload(ChatHandler* handler)
    {
        sAscArtifactMgr->LoadConfig();
        handler->SendSysMessage("mod-asc-artifact: 配置已重载。");
        return true;
    }

private:
    static Player* Target(ChatHandler* handler)
    {
        return handler->GetSession() ? handler->GetSession()->GetPlayer() : nullptr;
    }

};

void AddSC_mod_asc_artifact()
{
    new AscArtifactWorldScript();
    AddSC_asc_artifact_object();
    new AscArtifactPlayerScript();
    new AscArtifactUnitScript();
    new AscArtifactAllSpellScript();
    new AscArtifactGlobalScript();
    new AscArtifactCommandScript();
}