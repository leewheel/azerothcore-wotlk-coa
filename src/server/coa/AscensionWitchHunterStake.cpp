/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "AscensionWitchHunterStake.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "Unit.h"

namespace
{
//By leewheel 20261210 / 20261215
// 「巫猎·木桩」家族判定用的族系掩码（SpellClassMask 即 SpellFamilyFlags）。
// 最新客户端（2026-12-15，patch-M）Spell.dbc 里 680537 与 681347-681352 这七个法术实测是
// [0]=8 / [1]=0 / [2]=1024；12-10 的旧客户端数据是 [0]=0 / [1]=0 / [2]=1024。
// 兼容两版客户端数据，避免任一版本下 IsStakeInfo 恒为 false 导致：
//   1) 加载期七个法术的 Validate() 失败，Errors.log 逐条报
//      "_SpellScript::_Validate: Spell `xxxxx` did not pass Validate() function of script
//       `spell_ascension_witch_hunter_stake` - script will not be added to the spell"；
//   2) 脚本没挂上，CheckHealth（目标 35% 血以下才可施放）整条失效；
//   3) ApplyAscensionWitchHunterStakeContracts 同样不生效。
// 用 flag96::IsEqual 而不是常量对象：flag96 的构造函数不是 constexpr，写 constexpr 常量会编译失败。
//End By leewheel
enum HeartstopperSpells : uint32
{
    SPELL_HEARTSTOPPER_WINDOW = 681295
};

bool IsStakeInfo(SpellInfo const* spellInfo)
{
    if (!spellInfo || (spellInfo->Id != 680537 && (spellInfo->Id < 681347 || spellInfo->Id > 681352)))
        return false;

    SpellEffectInfo const& effect = spellInfo->Effects[EFFECT_0];
    SpellEffectInfo const& legacy = spellInfo->Effects[EFFECT_1];
    bool expectedLegacy = !legacy.Effect || (spellInfo->Id != 680537 &&
        legacy.Effect == SPELL_EFFECT_TRIGGER_SPELL && legacy.TriggerSpell == 680548 &&
        legacy.TargetA.GetTarget() == TARGET_UNIT_TARGET_ENEMY && !legacy.TargetB.GetTarget());
    return spellInfo->SpellFamilyName == uint32(CLASS_WITCH_HUNTER) + 6 &&
        (spellInfo->SpellFamilyFlags.IsEqual(8, 0, 1024) || spellInfo->SpellFamilyFlags.IsEqual(0, 0, 1024)) &&
        spellInfo->SchoolMask == SPELL_SCHOOL_MASK_NORMAL &&
        spellInfo->DmgClass == SPELL_DAMAGE_CLASS_MELEE && effect.Effect == SPELL_EFFECT_SCHOOL_DAMAGE &&
        effect.TargetA.GetTarget() == TARGET_UNIT_TARGET_ENEMY && !effect.TargetB.GetTarget() &&
        expectedLegacy && !spellInfo->Effects[EFFECT_2].Effect;
}

class spell_ascension_witch_hunter_stake : public SpellScript
{
    PrepareSpellScript(spell_ascension_witch_hunter_stake);

    bool Validate(SpellInfo const* spellInfo) override
    {
        return IsStakeInfo(spellInfo) && !spellInfo->TargetAuraState && !spellInfo->Effects[EFFECT_1].Effect;
    }

    SpellCastResult CheckHealth()
    {
        Unit* caster = GetCaster();
        Unit* target = GetExplTargetUnit();
        if (!caster || !target)
            return SPELL_FAILED_BAD_TARGETS;

        if (uint64(target->GetHealth()) * 100 <= uint64(target->GetMaxHealth()) * 35)
            return SPELL_CAST_OK;

        for (AuraEffect const* effect : caster->GetAuraEffectsByType(SPELL_AURA_ABILITY_IGNORE_AURASTATE))
            if (effect->IsAffectedOnSpell(GetSpellInfo()))
                return SPELL_CAST_OK;

        return SPELL_FAILED_TARGET_AURASTATE;
    }

    void ConsumeHeartstopper()
    {
        if (Unit* caster = GetCaster())
            caster->RemoveAurasDueToSpell(SPELL_HEARTSTOPPER_WINDOW);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_ascension_witch_hunter_stake::CheckHealth);
        AfterCast += SpellCastFn(spell_ascension_witch_hunter_stake::ConsumeHeartstopper);
    }
};
}

void ApplyAscensionWitchHunterStakeContracts(SpellInfo* spellInfo)
{
    if (!spellInfo)
        return;

    if (IsStakeInfo(spellInfo) && spellInfo->TargetAuraState == AURA_STATE_HEALTHLESS_35_PERCENT)
    {
        spellInfo->TargetAuraState = 0;
        spellInfo->Effects[EFFECT_1].Effect = 0;
    }

    if (spellInfo->Id == 680540 && spellInfo->SpellFamilyName == uint32(CLASS_WITCH_HUNTER) + 6 &&
        !spellInfo->SpellFamilyFlags && spellInfo->HasAttribute(SPELL_ATTR0_PASSIVE) &&
        spellInfo->TargetAuraState == AURA_STATE_HEALTHLESS_20_PERCENT &&
        spellInfo->Effects[EFFECT_0].IsAura(SPELL_AURA_PROC_TRIGGER_SPELL) &&
        spellInfo->Effects[EFFECT_0].TriggerSpell == SPELL_HEARTSTOPPER_WINDOW &&
        spellInfo->Effects[EFFECT_0].TargetA.GetTarget() == TARGET_UNIT_CASTER &&
        !spellInfo->Effects[EFFECT_0].TargetB.GetTarget() && !spellInfo->Effects[EFFECT_1].Effect &&
        !spellInfo->Effects[EFFECT_2].Effect)
    {
        spellInfo->TargetAuraState = 0;
    }
}

void AddAscensionWitchHunterStakeScripts()
{
    RegisterSpellScript(spell_ascension_witch_hunter_stake);
}
