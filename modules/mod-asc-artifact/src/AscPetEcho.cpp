#include "AscPetEcho.h"
#include "AscArtifactMgr.h"   // 「宠物+1」功能位靠神器加点解锁

#include "CellImpl.h"
#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "CreatureAI.h"
#include "GridNotifiers.h"
#include "GridNotifiersImpl.h"
#include "Log.h"
#include "Map.h"
#include "MotionMaster.h"
#include "Pet.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "TemporarySummon.h"

#include <algorithm>
#include <cmath>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace
{
    uint32 const ECHO_SYNC_MS       = 1000;    // 抄宠物属性的间隔
    uint32 const ECHO_SKILL_TICK_MS = 250;     // 检查宠物技能的间隔
    uint32 const ECHO_SKILL_MIN_MS  = 1000;    // 无冷却技能的最低间隔，避免每 tick 刷
    uint32 const ECHO_RESPAWN_MS    = 3000;    // 镜像丢了以后的重召延迟
    float  const ECHO_LEASH_DIST    = 60.0f;   // 离主人这么远就拉回来
    float  const ECHO_FOLLOW_DIST   = 2.0f;

    // 宠物身上「会自动放的技能」：自动施放列表 + 宠物已学的启用技能，两边合一次
    void CollectPetSpells(Pet* pet, std::vector<uint32>& ids)
    {
        for (uint8 i = 0; i < pet->GetPetAutoSpellSize(); ++i)
            if (uint32 id = pet->GetPetAutoSpellOnPos(i))
                ids.push_back(id);

        for (auto const& pair : pet->m_spells)
            if (pair.second.active == ACT_ENABLED)
                ids.push_back(pair.first);

        std::sort(ids.begin(), ids.end());
        ids.erase(std::unique(ids.begin(), ids.end()), ids.end());
    }

    /*
     * 把镜像的战斗身份对齐本体宠物。
     *
     * 这一条是施法能不能过的关键：真宠物身上有 UNIT_FLAG_PLAYER_CONTROLLED，
     * 核心的 Unit::_IsValidAttackTarget() 会据此走"玩家单位"那条判定；
     * 镜像原来是普通的 TempSummon，同一套判定会把它当野怪/不可攻击对象，
     * 于是法术的显式目标校验直接返回 SPELL_FAILED_BAD_TARGETS(12)。
     */
    void MirrorBattleFlags(Pet* pet, Creature* echo)
    {
        if (echo->GetFaction() != pet->GetFaction())
            echo->SetFaction(pet->GetFaction());

        if (pet->HasUnitFlag(UNIT_FLAG_PLAYER_CONTROLLED))
            echo->SetUnitFlag(UNIT_FLAG_PLAYER_CONTROLLED);
        else
            echo->RemoveUnitFlag(UNIT_FLAG_PLAYER_CONTROLLED);

        if (pet->IsImmuneToNPC())
            echo->SetUnitFlag(UNIT_FLAG_IMMUNE_TO_NPC);
        else
            echo->RemoveUnitFlag(UNIT_FLAG_IMMUNE_TO_NPC);

        // 召唤模板可能带上"不可选中/不可攻击"这类旗标，一律清掉
        echo->RemoveUnitFlag(UNIT_FLAG_NOT_SELECTABLE);
        echo->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE);
        echo->RemoveUnitFlag(UNIT_FLAG_NON_ATTACKABLE_2);
        echo->RemoveUnitFlag(UNIT_FLAG_NOT_ATTACKABLE_1);
    }

    /*
     * 镜像的 AI：
     *   - 不主动 aggro（MoveInLineOfSight 空实现），只打「主人正在打的那个」
     *   - 跟随时用 MoveFollow；玩家没有目标就回来跟着
     *   - 每 250ms 用真实宠物同一套流程放宠物的技能（Spell + CanAutoCast + prepare），
     *     冷却走生物自己的 AddSpellCooldown，每个技能互不影响
     */
    class AscPetEchoAI : public CreatureAI
    {
    public:
        AscPetEchoAI(Creature* creature, bool debug, float followAngle)
            : CreatureAI(creature), _debug(debug), _followAngle(followAngle)
        {
            LOG_INFO("module", "mod-asc-artifact: [echo] AI 挂上 guid={} entry={}",
                creature->GetGUID().ToString(), creature->GetEntry());
        }

        void MoveInLineOfSight(Unit* /*who*/) override { }
        void AttackedBy(Unit* /*attacker*/) override { }

        //By leewheel 20270101 bug_344：镜像不按怪物那套「脱战回家」走。寻路一时失败会触发核心 10 秒躲避计时，
        // 默认处理是 EnterEvadeMode→CombatStop 清目标→MoveFollow 回主人脚边，然后整场战斗都在主人身边站着不动（玩家说的「看戏」）。
        // 这里只清掉「不可抵达」标记并重新挂追击，目标本身不丢。
        void EvadeTimerExpired() override
        {
            me->SetCannotReachTarget();
            if (!me->IsInEvadeMode())
            {
                if (Unit* victim = me->GetVictim())
                    if (victim->IsAlive())
                        me->GetMotionMaster()->MoveChase(victim);
                return;
            }
            CreatureAI::EvadeTimerExpired();
        }
        //End By leewheel

        void UpdateAI(uint32 diff) override
        {
            if (!_firstTick)
            {
                _firstTick = true;
                Player* o = OwnerPlayer();
                LOG_INFO("module", "mod-asc-artifact: [echo] 第一次 tick guid={} summon={} owner={}",
                    me->GetGUID().ToString(), me->IsSummon() ? "yes" : "no",
                    o ? o->GetName() : "null");
            }

            //By leewheel 20270101 bug_344：镜像按「玩家宠物」的语义运行，不参与 NPC 的呼叫支援。
            // 镜像 IsControlledByPlayer() 为 false，Unit::Attack 会走 NPC 分支触发 CallAssistance + 周期协助，
            // 把附近的 NPC 卷进战斗；这里每拍把协助开关压住。
            me->SetNoCallAssistance(true);
            me->SetAssistanceTimer(0);
            //End By leewheel
            for (auto itr = _cooldowns.begin(); itr != _cooldowns.end();)
            {
                if (itr->second <= diff)
                    itr = _cooldowns.erase(itr);
                else
                {
                    itr->second -= diff;
                    ++itr;
                }
            }

            Player* owner = OwnerPlayer();
            if (!owner || !owner->IsAlive())
                return;

            // 拴绳：跨不了图的镜像在这里也自然停手（找不到主人）
            if (!me->IsWithinDistInMap(owner, ECHO_LEASH_DIST))
            {
                me->AttackStop();
                me->NearTeleportTo(owner->GetPositionX(), owner->GetPositionY(),
                    owner->GetPositionZ(), owner->GetOrientation());
                return;
            }

            Unit* target = PickTarget(owner);
            if (!target)                            // 主人没在打人 -> 回到主人身边
            {
                if (me->GetVictim() ||
                    me->GetMotionMaster()->GetCurrentMovementGeneratorType() != FOLLOW_MOTION_TYPE)
                {
                    me->AttackStop();
                    me->GetMotionMaster()->Clear(false);
                    me->GetMotionMaster()->MoveFollow(owner, ECHO_FOLLOW_DIST, _followAngle);
                }
                return;
            }

            if (me->GetVictim() != target)
            {
                LOG_INFO("module", "mod-asc-artifact: [echo] 换目标 {} -> {}",
                    me->GetVictim() ? me->GetVictim()->GetName() : "无", target->GetName());
                me->AttackStop();
                AttackStart(target);
            }
            //By leewheel 20270101 bug_344：已经有目标却没在追（例如跟随/脱战切换后只剩受害者住），
            // Unit::Attack 对同一目标第二次调用会直接返回 false 导致 MoveChase 不再挂上，这里补一次追击。
            else if (!me->IsWithinMeleeRange(target) &&
                     me->GetMotionMaster()->GetCurrentMovementGeneratorType() != CHASE_MOTION_TYPE)
            {
                me->GetMotionMaster()->MoveChase(target);
            }
            //End By leewheel

            DoMeleeAttackIfReady();

            _skillMs += diff;
            if (_skillMs < ECHO_SKILL_TICK_MS)
                return;
            _skillMs = 0;

            CastPetSkills(owner, target);
        }

    private:
        Player* OwnerPlayer() const
        {
            if (!me->IsSummon())
                return nullptr;

            TempSummon* summon = me->ToTempSummon();
            if (!summon)
                return nullptr;

            Unit* owner = summon->GetSummonerUnit();
            return owner && owner->IsPlayer() ? owner->ToPlayer() : nullptr;
        }

        void Dbg(Player* owner, std::string const& msg)
        {
            if (!_debug || !owner)
                return;
            ChatHandler(owner->GetSession()).SendSysMessage("[回声] " + msg);
        }

        /*
         * 找目标。注意：玩家放法术时 GetVictim() 一直是空的（只有真的上前平砍才会设），
         * 所以必须补三档：自己的目标 / 正在打主人的人 / 正在打自己的人 / 主人身边正在战斗的敌人。
         */
        Unit* PickTarget(Player* owner)
        {
            Unit* target = nullptr;

            // 1) 主人平砍的目标
            if (Unit* v = owner->GetVictim())
                if (v->IsAlive() && me->CanSeeOrDetect(v))
                    target = v;

            //By leewheel 20270101 bug_344：本体宠物正在打的目标才是「主人在打谁」最可靠的口径。
            // 玩家用远程/法术输出、或只给宠物下了攻击指令时 owner->GetVictim() 一直为空，
            // 老逻辑五档全落空 → 返回 null → AttackStop + MoveFollow 回主人脚边站着（玩家反馈的「看戏」，日志整场只抢到过两次目标）。
            if (!target)
                if (Pet* pet = owner->GetPet())
                    if (Unit* v = pet->GetVictim())
                        if (v->IsAlive() && me->CanSeeOrDetect(v))
                            target = v;
            //End By leewheel

            // 2) 自己当前的目标
            if (!target)
                if (Unit* v = me->GetVictim())
                    if (v->IsAlive() && me->IsWithinDistInMap(v, ECHO_LEASH_DIST))
                        target = v;

            // 3) 正在打主人的人
            if (!target)
                if (Unit* a = owner->getAttackerForHelper())
                    if (a->IsAlive() && me->CanSeeOrDetect(a))
                        target = a;

            // 4) 正在打自己的人
            if (!target)
                if (Unit* a = me->getAttackerForHelper())
                    if (a->IsAlive())
                        target = a;

            // 5) 主人战斗中，身边 30 码内正在战斗的敌对目标
            if (!target && owner->IsInCombat())
            {
                Unit* found = nullptr;
                Acore::NearestAttackableUnitInObjectRangeCheck check(owner, me, 30.0f);
                Acore::UnitLastSearcher<Acore::NearestAttackableUnitInObjectRangeCheck> searcher(owner, found, check);
                Cell::VisitObjects(owner, searcher, 30.0f);
                if (found && found->IsAlive() && found->IsInCombat())
                    target = found;
            }

            //By leewheel 20270101 bug_344：兜底——绝不能把主人本人、镜像自己或主人的友方（本体宠物/别的召唤物）当目标
            if (target && (target == owner || target == me || target->IsFriendlyTo(owner)))
                target = nullptr;
            //End By leewheel

            return target;
        }

        // 和 PetAI 完全一致的放法：canAutoCast 过了才真正 prepare，冷却记在生物身上
        void CastPetSkills(Player* owner, Unit* victim)
        {
            Pet* pet = owner->GetPet();
            if (!pet || !pet->IsAlive())
                return;

            std::vector<uint32> ids;
            CollectPetSpells(pet, ids);

            if (!_reported && _debug)
            {
                _reported = true;
                std::string list;
                for (uint32 id : ids)
                    list += (list.empty() ? "" : ",") + std::to_string(id);
                Dbg(owner, "宠物技能 " + std::to_string(ids.size()) + " 条：" + (list.empty() ? "（空）" : list));
            }

            for (uint32 spellId : ids)
            {
                if (!spellId || _cooldowns.find(spellId) != _cooldowns.end())
                    continue;

                SpellInfo const* info = sSpellMgr->GetSpellInfo(spellId);
                if (!info || info->IsPassive())
                    continue;

                // 镜像自己的冷却还没转好，直接跳过，省得每 tick new 一个 Spell
                if (me->HasSpellCooldown(spellId))
                    continue;

                // 正面技能打自己，负面技能打主人的目标
                Unit* castTarget = info->IsPositive() ? me : victim;
                if (!castTarget || !castTarget->IsAlive())
                    continue;

                //By leewheel 20270101 bug_344：负面技能绝不能落在主人本人、镜像自己或主人的友方身上
                //（玩家反馈使用 GM 召唤的宠物做镜像时，镜像偶发「反而攻击我」）
                if (!info->IsPositive() &&
                    (castTarget == owner || castTarget == me || castTarget->IsFriendlyTo(owner)))
                    continue;
                //End By leewheel

                Spell* spell = new Spell(me, info, TRIGGERED_NONE);
                spell->LoadScripts();
                spell->m_targets.SetUnitTarget(castTarget);

                SpellCastResult const check = spell->CheckPetCast(castTarget);

                // 拆检：CheckCast 里跟目标有关的几条独立校验，失败时全部打出来定位
                SpellCastResult const expRes = info->CheckExplicitTarget(me, castTarget, nullptr);
                SpellCastResult const tgtRes = info->CheckTarget(me, castTarget, false);
                SpellCastResult const rngRes = spell->CheckRange(false);

                // 正常过检：走 PetAI 那条 prepare 路径
                if (check == SPELL_CAST_OK || check == SPELL_FAILED_UNIT_NOT_INFRONT)
                {
                    me->AddSpellCooldown(spellId, 0, 0);
                    _cooldowns[spellId] = std::max(ECHO_SKILL_MIN_MS, info->GetRecoveryTime());
                    if (_logged.insert(spellId).second)
                        Dbg(owner, "技能 " + std::to_string(spellId) + " 正常施放");
                    SpellCastTargets targets;
                    targets.SetUnitTarget(castTarget);
                    spell->prepare(&targets);
                    continue;
                }

                delete spell;

                // 过检失败：再强制触发一次（TRIGGERED_FULL_MASK 会跳过资源/GCD/施法状态这类限制），
                // 并把两个错误码打出来，方便定位到底是哪一项卡住
                SpellCastResult const forced = me->CastSpell(castTarget, spellId, true);
                if (forced == SPELL_CAST_OK)
                {
                    me->AddSpellCooldown(spellId, 0, 0);
                    _cooldowns[spellId] = std::max(ECHO_SKILL_MIN_MS, info->GetRecoveryTime());
                }

                if (_logged.insert(spellId).second)
                    Dbg(owner, "技能 " + std::to_string(spellId) +
                        " check=" + std::to_string(static_cast<int>(check)) +
                        " trigger=" + std::to_string(static_cast<int>(forced)) +
                        " exp=" + std::to_string(static_cast<int>(expRes)) +
                        " tgt=" + std::to_string(static_cast<int>(tgtRes)) +
                        " rng=" + std::to_string(static_cast<int>(rngRes)) +
                        " atk=" + std::to_string(me->_IsValidAttackTarget(castTarget, info) ? 1 : 0) +
                        " cua=" + std::to_string(sScriptMgr->CanUnitAttack(me, castTarget, info) ? 1 : 0) +
                        " pc=" + std::to_string(me->HasUnitFlag(UNIT_FLAG_PLAYER_CONTROLLED) ? 1 : 0) +
                        " immN=" + std::to_string(me->IsImmuneToNPC() ? 1 : 0) +
                        " tImN=" + std::to_string(castTarget->IsImmuneToNPC() ? 1 : 0) +
                        " tSel=" + std::to_string(castTarget->HasUnitFlag(UNIT_FLAG_NOT_SELECTABLE) ? 1 : 0) +
                        " r1=" + std::to_string(int(me->GetReactionTo(castTarget))) +
                        " r2=" + std::to_string(int(castTarget->GetReactionTo(me))) +
                        " see=" + std::to_string(me->CanSeeOrDetect(castTarget, false) ? 1 : 0) +
                        " mask=" + std::to_string(info->GetExplicitTargetMask()));
            }
        }

        std::unordered_map<uint32, uint32> _cooldowns;
        std::unordered_set<uint32> _logged;
        uint32 _skillMs = 0;
        bool _debug = false;
        bool _reported = false;
        bool _firstTick = false;
        float _followAngle = -M_PI * 0.5f;   // 站在主人右手边（原版宠物在左边）
    };
}

AscPetEchoMgr* AscPetEchoMgr::instance()
{
    static AscPetEchoMgr mgr;
    return &mgr;
}

void AscPetEchoMgr::LoadConfig()
{
    _enabled    = sConfigMgr->GetOption<bool>("AscArtifact.PetEcho.Enable", true);
    _damagePct  = sConfigMgr->GetOption<float>("AscArtifact.PetEcho.DamagePercent", 100.0f);
    _lifetimeMs = sConfigMgr->GetOption<uint32>("AscArtifact.PetEcho.LifetimeSeconds", 60u) * 1000u;
    _debug      = sConfigMgr->GetOption<bool>("AscArtifact.PetEcho.Debug", false);
    _followAngle = sConfigMgr->GetOption<float>("AscArtifact.PetEcho.FollowAngle", float(-M_PI * 0.5f));
    if (_lifetimeMs < 15000u)
        _lifetimeMs = 15000u;
}

//By leewheel 20261228 线程安全：MapUpdater 多 worker 并发跑 OnPlayerUpdate 时，原 _states 无锁并发 _Try_emplace/rehash 会在哈希桶重建时堆损坏（living 17:53:46 C0000005）。
// 改为窄锁拷出副本 -> 锁外执行游戏逻辑（不持锁召唤/清怪） -> 窄锁写回。
void AscPetEchoMgr::Update(Player* player, uint32 diff)
{
    if (!_enabled || !player || !player->IsInWorld())
        return;

    uint32 const key = player->GetGUID().GetCounter();
    EchoState state;
    {
        std::lock_guard<std::mutex> lock(_statesMutex);
        auto it = _states.find(key);
        if (it != _states.end())
            state = it->second;
    }

    UpdateState(player, diff, state);

    if (player->IsInWorld())
    {
        std::lock_guard<std::mutex> lock(_statesMutex);
        _states[key] = state;
    }
}

void AscPetEchoMgr::UpdateState(Player* player, uint32 diff, EchoState& state)
{
    uint32 const key = player->GetGUID().GetCounter();

    // 「宠物+1」功能位：神器界面给这一格加点（花 1 点）才解锁，右键退掉这一点就立刻收起
    if (sAscArtifactMgr->FuncRank(key, ASC_FUNC_PET_ECHO) < 1)
    {
        DropEcho(player, state);
        state.Pet.Clear();
        state.RespawnMs = ECHO_RESPAWN_MS;
        return;
    }

    Pet* pet = player->GetPet();
    if (!pet || !pet->IsAlive() || !player->IsAlive())
    {
        DropEcho(player, state);
        state.RespawnMs = ECHO_RESPAWN_MS;
        state.Pet.Clear();
        return;
    }

    // 换了宠物：旧镜像直接丢掉，立刻按新宠物重建
    if (state.Pet != pet->GetGUID())
    {
        DropEcho(player, state);
        state.Pet = pet->GetGUID();
        state.RespawnMs = 0;
    }

    Creature* echo = state.Echo ? player->GetMap()->GetCreature(state.Echo) : nullptr;

    // 影子丢了（跨图 / 被清）或者死了：等几秒再召
    if (state.Echo && (!echo || !echo->IsAlive()))
    {
        if (echo)
            echo->DespawnOrUnsummon();      // 死了不留尸体，立刻清掉
        state.Echo.Clear();
        state.SyncMs = 0;
        state.RespawnMs = ECHO_RESPAWN_MS;
        echo = nullptr;
    }

    if (!echo)
    {
        if (state.RespawnMs > diff)
        {
            state.RespawnMs -= diff;
            return;
        }
        state.RespawnMs = 0;
        SummonEcho(player, pet, state);
        return;
    }

    if (state.SyncMs > diff)
    {
        state.SyncMs -= diff;
        return;
    }
    state.SyncMs = ECHO_SYNC_MS;

    SyncEcho(pet, echo);

    // 兜底寿命：一直找得到就一直续
    if (echo->IsSummon())
        if (TempSummon* summon = echo->ToTempSummon())
            summon->SetTimer(_lifetimeMs);
}

void AscPetEchoMgr::OnPlayerLogout(Player* player)
{
    if (!player)
        return;

    uint32 const key = player->GetGUID().GetCounter();
    EchoState state;
    {
        std::lock_guard<std::mutex> lock(_statesMutex);
        auto itr = _states.find(key);
        if (itr == _states.end())
            return;
        state = itr->second;
        _states.erase(itr);
    }

    DropEcho(player, state);
}

void AscPetEchoMgr::DropEcho(Player* player, EchoState& state)
{
    if (state.Echo)
    {
        LOG_INFO("module", "mod-asc-artifact: [echo] 清除镜像 guid={}", state.Echo.ToString());
        if (player && player->IsInWorld())
            if (Creature* echo = player->GetMap()->GetCreature(state.Echo))
                echo->DespawnOrUnsummon();
        state.Echo.Clear();
    }
    state.SyncMs = 0;
}

void AscPetEchoMgr::SummonEcho(Player* player, Pet* pet, EchoState& state)
{
    /*
     * 出生点直接落在玩家右手边。
     * 用的是和 MoveFollow 完全同一套角度公式（核心 GetNearPoint2D 就是
     * pos + dist*(cos(o+angle), sin(o+angle))），所以一召出来就已经站在
     * 跟随位置上，不会先出现在别处再横着走过去。
     */
    float const o = player->GetOrientation();
    float const off = o + _followAngle;
    Position pos(player->GetPositionX() + ECHO_FOLLOW_DIST * float(std::cos(off)),
                 player->GetPositionY() + ECHO_FOLLOW_DIST * float(std::sin(off)),
                 player->GetPositionZ(), o);

    // 无 summon properties -> UNIT_MASK_SUMMON 的 TempSummon，不触发 SetMinion 的单宠逻辑
    Creature* echo = player->SummonCreature(pet->GetEntry(), pos, TEMPSUMMON_TIMED_OR_DEAD_DESPAWN,
        _lifetimeMs, 0, nullptr, false);
    if (!echo)
    {
        LOG_INFO("module", "mod-asc-artifact: [echo] 召唤失败 entry={} player={}", pet->GetEntry(), player->GetName());
        state.RespawnMs = ECHO_RESPAWN_MS;   // 召不出来就等几秒再试，别每 tick 刷
        return;
    }

    LOG_INFO("module", "mod-asc-artifact: [echo] 召唤成功 entry={} guid={} player={}",
        pet->GetEntry(), echo->GetGUID().ToString(), player->GetName());

    /*
     * TempSummon 只把 summoner 记在自己的 m_summonerGUID 里，不会写 UNIT_FIELD_SUMMONEDBY
     * （那个字段只有 Unit::SetOwnerGUID 会写）。不补这一步有两个后果：
     *   1. 客户端姓名板上不显示「<主人>的仆从」，玩家分不清这两只是谁召唤的；
     *   2. 核心侧 GetOwnerGUID() 是空的，宠物/守护判定拿不到主人，容易把镜像当无主野怪。
     */
    echo->SetOwnerGUID(player->GetGUID());
    echo->SetCreatorGUID(player->GetGUID());

    echo->SetFaction(pet->GetFaction());
    MirrorBattleFlags(pet, echo);
    echo->SetLevel(pet->GetLevel());
    echo->SetNativeDisplayId(pet->GetDisplayId());
    echo->SetDisplayId(pet->GetDisplayId());
    echo->SetObjectScale(pet->GetObjectScale());
    echo->SetName(pet->GetName());
    echo->SetMaxHealth(pet->GetMaxHealth());
    echo->SetHealth(echo->GetMaxHealth());
    echo->AIM_Initialize(new AscPetEchoAI(echo, _debug, _followAngle));

    state.Echo = echo->GetGUID();
    state.SyncMs = ECHO_SYNC_MS;
    state.RespawnMs = 0;

    SyncEcho(pet, echo);

    if (!echo->GetVictim())
    {
        echo->GetMotionMaster()->Clear(false);
        echo->GetMotionMaster()->MoveFollow(player, ECHO_FOLLOW_DIST, _followAngle);
    }
}

void AscPetEchoMgr::SyncEcho(Pet* pet, Creature* echo)
{
    float const scale = _damagePct / 100.0f;

    echo->SetBaseWeaponDamage(BASE_ATTACK, MINDAMAGE,
        pet->GetFloatValue(UNIT_FIELD_MINDAMAGE) * scale);
    echo->SetBaseWeaponDamage(BASE_ATTACK, MAXDAMAGE,
        pet->GetFloatValue(UNIT_FIELD_MAXDAMAGE) * scale);
    echo->UpdateDamagePhysical(BASE_ATTACK);

    uint32 const swing = pet->GetAttackTime(BASE_ATTACK);
    if (swing && echo->GetAttackTime(BASE_ATTACK) != swing)
        echo->SetAttackTime(BASE_ATTACK, swing);

    if (echo->GetMaxHealth() != pet->GetMaxHealth())
    {
        echo->SetMaxHealth(pet->GetMaxHealth());
        echo->SetHealth(echo->GetMaxHealth());
    }

    if (echo->GetDisplayId() != pet->GetDisplayId())
    {
        echo->SetNativeDisplayId(pet->GetDisplayId());
        echo->SetDisplayId(pet->GetDisplayId());
    }

    if (echo->GetObjectScale() != pet->GetObjectScale())
        echo->SetObjectScale(pet->GetObjectScale());

    // 资源（法力/怒气/符文能量/集中）跟着本体宠物走，不然耗蓝技能放两下就没了
    for (uint8 p = POWER_MANA; p < MAX_POWERS; ++p)
    {
        Powers const pw = Powers(p);
        uint32 const maxPower = pet->GetMaxPower(pw);
        if (echo->GetMaxPower(pw) != maxPower)
            echo->SetMaxPower(pw, maxPower);
        if (echo->GetPower(pw) != pet->GetPower(pw))
            echo->SetPower(pw, pet->GetPower(pw));
    }

    // 阵营/玩家控制标记每秒再对齐一次，防止被别的东西改回去
    MirrorBattleFlags(pet, echo);

    //By leewheel 20270101 bug_344：镜像按玩家宠物语义运行，不呼叫周围 NPC 支援、不参与周期协助
    echo->SetNoCallAssistance(true);
    echo->SetAssistanceTimer(0);
    //End By leewheel
}
