-- By leewheel 20261210
-- 时空法师（职业 22）客户端技能说明的中文槽补齐。
--
-- 【背景】本次核心更新按 ADR 0021/0017/0022/0034/0041 与 Q-ch 系列裁定，改写了时空法师 29 个法术
--   的客户端说明（Description / ToolTip 的英文原文）。这些改动只动了英文列，中文两列没跟上，
--   中文玩家会看到英文说明 —— 必须同步补 DescriptionChs / ToolTipChs。
--
-- 【做法】中文只写独立两列（DescriptionChs / ToolTipChs），绝不写进英文列 Description / ToolTip（铁律）。
--   ToolTip 为 NULL 的条目，中文 ToolTip 也留 NULL，让客户端用自身文案。
--
-- 【译文口径】
--   Chronomancer   时空法师（沿用 rev_20261203_054 已有译名）
--   Epoch          纪元
--   Aeon           永世
--   Echo Fragment  回响碎片
--   Chromatic Damage 多彩伤害
--   Arcane Damage  奥术伤害
--   Infinite Shield 无限护盾
--   Infinite Keeper 无限守护者
--   Gravity Bomb   重力炸弹
--   Slipstream     滑流
--   Mass Babify    群体幼化
--   Babify         幼化
--   Timerend       时光终结
--   Unmake         归无
--   Wand of Time   时光魔杖
--   Artificer's Wand 匠师魔杖
--   Distortion Spell 扭曲法术
--   Continuum Spell 连续法术
--   Endless Sands  无尽之沙
--   Accelerated Recovery 加速复原
--   Hasten         加速
--   Dimensional Divergence 维度分歧
--   Temporal Anomaly 时间异常
--   Temporal Focus 时间专注
--   Decomposition  分解
--   Flux Emitter   通量发射器
--   Singularity Core 奇点核心
--   Arc Collision  弧光碰撞
--   Crystal Cannon 水晶炮
--   Rippling Oblivion 涟漪湮灭
--   Wonders of Time 时光奇迹
--   Discovery      发现
--   Frayed         撕裂
--   Rewind         回溯
--
-- 幂等：全部 DELETE 后 INSERT，重复执行结果一致。
-- End By leewheel

DELETE FROM `coa_client_spell_description` WHERE `ID` IN
  (501831, 501832, 501833, 501834, 501835, 510237, 520457, 520458, 520855, 524853, 560134, 560386, 560541,
   570149, 572578, 572723, 704197, 707312, 707565, 707566, 707567, 801281, 801291, 801304, 802597, 804435,
   804438, 806290, 806292, 806312);

INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(501831,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(501832,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(501833,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(501834,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(501835,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(510237,
 'Stop your enemies'' timeline, interrupting their spell cast for $d.\r\n\r\nSuccessfully interrupting an enemy will additionally silence them for $d.',
 NULL,
 '停下敌人的时间线，打断其施法，持续 $d。\r\n\r\n成功打断敌人后，还会额外使其沉默 $d。',
 NULL),
(520457,
 'Shield an ally with 10 charges of |cFFFFFFFFInfinite Shield|r for $d. Each time they take damage, they will be healed for ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} and lose 1 charge.\r\n\r\nCan only occur once per sec and can only affect 1 target at a time.',
 'You will heal for ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} health when you take damage.',
 '为一名盟友套上 10 层|cFFFFFFFF无限护盾|r，持续 $d。每次受到伤害时，为其恢复 ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命，并消耗 1 层。\r\n\r\n每秒最多触发一次，同时只能作用于 1 个目标。',
 '你受到伤害时会恢复 ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命。'),
(520458,
 'You will heal for ${($m1+0+$SP*.25)*((100+$887010ppl3)/100)} health when you take damage.',
 'You will heal for ${($m1+$ppl1+$SP*.25)*((100+$887010ppl3)/100)} health when you take damage.',
 '你受到伤害时会恢复 ${($m1+0+$SP*.25)*((100+$887010ppl3)/100)} 点生命。',
 '你受到伤害时会恢复 ${($m1+$ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命。'),
(520855,
 'Transform all enemies into a baby, preventing them from acting for $d (8 sec vs players), damage dealt will interrupt this effect. \r\n\r\nWhile babified, enemies will rapidly regenerate health. \r\n\r\nScales with modifiers to |cffffffffBabify|r.',
 NULL,
 '把所有敌人变成婴儿，使其在 $d 内无法行动（对玩家为 8 秒），受到伤害会打断该效果。\r\n\r\n被幼化期间，敌人会快速恢复生命。\r\n\r\n受|cffffffff幼化|r的各种加成影响。',
 NULL),
(524853,
 '|cffd480ffDistortion Spell|r\r\nCreate a timestorm around an enemy that causes them and up to $i nearby enemies to take ${($d*1000/$T1)*($m1+0+$SP*0.12)} Arcane damage, repeating over $d. \r\n\r\nDuration increased by $/1000;807711s1 sec for each |cffffffffEcho Fragment|r consumed. ',
 'Dealing ${$w1} Arcane Damage to enemies within $a1 yds.',
 '|cffd480ff扭曲法术|r\r\n在敌人周围制造一场时间风暴，使其及最多 $i 名附近敌人受到 ${($d*1000/$T1)*($m1+0+$SP*0.12)} 点奥术伤害，在 $d 内反复触发。\r\n\r\n每消耗一枚|cffffffff回响碎片|r，持续时间延长 $/1000;807711s1 秒。',
 '对 $a1 码内的敌人造成 ${$w1} 点奥术伤害。'),
(560134,
 '',
 'launches 2 wand attacks',
 '',
 '发动 2 次魔杖攻击'),
(560386,
 '|cFFFFFFFFRipple|r deals periodic damage to enemies within $560387a yds for ${$560387m1+$560387ppl1+$SP*0.385} every $560388t sec.',
 NULL,
 '|cFFFFFFFF涟漪|r每 $560388t 秒对 $560387a 码内的敌人造成 ${$560387m1+$560387ppl1+$SP*0.385} 点周期伤害。',
 NULL),
(560541,
 'Increases the spell haste of all party and raid members by $s1%.\n\nDoes not stack with similar effects.\r\n\r\nAdditionally, all direct healing done now has a $h% chance to grant you |cffffffffEndless Sands|r.@s:806728:0@',
 NULL,
 '使所有小队与团队成员的法术急速提高 $s1%。\n\n不与同类效果叠加。\r\n\r\n此外，你所有的直接治疗现在有 $h% 几率为你附加|cffffffff无尽之沙|r。@s:806728:0@',
 NULL),
(570149,
 'Increases the bonus healing scaling of |cffffffffAccelerated Recovery|r by $s1%.\r\n\r\nYour |cffffffffAccelerated Recovery|r instantly heals the target for 12% of the total periodic effect.',
 NULL,
 '使|cffffffff加速复原|r的治疗加成系数提高 $s1%。\r\n\r\n你的|cffffffff加速复原|r会立即为目标恢复相当于其周期效果总量 12% 的生命。',
 NULL),
(572578,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(572723,
 'Increases the critical damage of |cffffffffChromatic Shard|r and |cffffffffAnomaly Spikes|r by a percentage equal to your spell critical strike chance, up to a maximum of 100%.',
 'Increases the critical damage of |cffffffffChromatic Shard|r and |cffffffffAnomaly Spikes|r by a percentage equal to your spell critical strike chance, up to a maximum of 100%.',
 '使|cffffffff多彩碎片|r与|cffffffff异常尖刺|r的暴击伤害提高，提高的百分比等于你的法术暴击几率，最高 100%。',
 '使|cffffffff多彩碎片|r与|cffffffff异常尖刺|r的暴击伤害提高，提高的百分比等于你的法术暴击几率，最高 100%。'),
(704197,
 'At 3 stacks, your next |cFFFFFFFFWand of Time|r or |cFFFFFFFFArtificer''s Wand|r causes an additional strike for weapon damage plus ${$806201m1+$spa*0.212+$SPI*0.25+$RAP*0.1} Arcane Damage, scaling with Spirit.',
 'At 3 stacks, your next |cFFFFFFFFWand of Time|r or |cFFFFFFFFArtificer''s Wand|r causes an additional strike for weapon damage plus ${1+$floor($806201ppl1)+$spa*0.212+$SPI*0.25+$RAP*0.1} Arcane Damage, scaling with Spirit.',
 '叠到 3 层时，你下一次|cFFFFFFFF时光魔杖|r或|cFFFFFFFF匠师魔杖|r会额外发动一次攻击，造成武器伤害外加 ${$806201m1+$spa*0.212+$SPI*0.25+$RAP*0.1} 点奥术伤害，并受精神加成。',
 '叠到 3 层时，你下一次|cFFFFFFFF时光魔杖|r或|cFFFFFFFF匠师魔杖|r会额外发动一次攻击，造成武器伤害外加 ${1+$floor($806201ppl1)+$spa*0.212+$SPI*0.25+$RAP*0.1} 点奥术伤害，并受精神加成。'),
(707312,
 'While |cfffffffHasten|r is active the cooldowns of |cffffffffDimensional Divergence|r, |cffffffffTemporal Anomaly|r, and |cffffffffTemporal Focus|r are reduced by 10% every 2 sec.',
 NULL,
 '|cfffffff加速|r激活期间，|cffffffff维度分歧|r、|cffffffff时间异常|r与|cffffffff时间专注|r的冷却每 2 秒缩短 10%。',
 NULL),
(707565,
 'Target an enemy and slip them into another dimension for $d, banishing them and making them immune to damage.\r\n\r\nActivate this abilty again before the duration expires to choose a new location to place that enemy within 20 yds.',
 NULL,
 '对一名敌人施放，将其送入另一个维度，持续 $d，期间放逐该敌人并使其免疫伤害。\r\n\r\n在持续时间结束前再次使用本技能，可在 20 码内为这名敌人重新选择落点。',
 NULL),
(707566,
 'Activate this abilty before the duration of |cffffffffSlipstream|r on your target expires to choose a new location to place that enemy within 20 yds.',
 NULL,
 '在你目标身上的|cffffffff滑流|r持续时间结束前使用本技能，可在 20 码内为这名敌人重新选择落点。',
 NULL),
(707567,
 'Activate this abilty before the duration of |cffffffffSlipstream|r on your target expires to choose a new location to place that enemy within 20 yds.',
 NULL,
 '在你目标身上的|cffffffff滑流|r持续时间结束前使用本技能，可在 20 码内为这名敌人重新选择落点。',
 NULL),
(801281,
 'Place a gravity bomb on the target. After $d they explode for ${($801282m1+$801282ppl1+$SP*1.2+$RAP*0.3)} Chromatic Damage in a $801254a1 yds radius.\r\n\r\nDirectly before the explosion occurs, all enemies within $801254a2 yds are teleported to the initial target.',
 NULL,
 '在目标身上放置一枚重力炸弹。$d 后引爆，对 $801254a1 码范围造成 ${($801282m1+$801282ppl1+$SP*1.2+$RAP*0.3)} 点多彩伤害。\r\n\r\n爆炸发生前一刻，$801254a2 码内的所有敌人都会被传送到最初的目标处。',
 NULL),
(801291,
 'Rend the fabric of time, dealing ${($d*1000/$t1)*($m1+0+$SP*0.19)} Chromatic Damage over $d.\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 NULL,
 '撕裂时间的织线，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 NULL),
(801304,
 'Hasten time for an ally, increasing movement speed and haste by $s1%$?s706107[ and granting them a $803382h% chance when they deal damage to strike the target an additional time equal to $803382s1% of the damage dealt][]. Lasts $d.$?s706099[\r\n\r\nWhile active the cooldowns of |cffffffffDimensional Divergence|r, |cffffffffTemporal Anomaly|r, and |cffffffffTemporal Focus|r are reduced by $707312s1% every $712371t1 sec.][]',
 NULL,
 '为一名盟友加速时间，使其移动速度与急速提高 $s1%$?s706107[，并使其造成伤害时有 $803382h% 几率对目标追加一次攻击，伤害为所造成伤害的 $803382s1%][]。持续 $d。$?s706099[\r\n\r\n激活期间，|cffffffff维度分歧|r、|cffffffff时间异常|r与|cffffffff时间专注|r的冷却每 $712371t1 秒缩短 $707312s1%。][]',
 NULL),
(802597,
 '$?s92120[|cffd480ffDistortion Spell|r\r\n][]Decompose an enemy, dealing $s1 Chromatic Damage in each of 10 instances over $d (more with haste). This damage is dealt slowly, and accelerates as it reaches the full duration. $?s92120[ \r\n\r\nDamage increased by $804455s1% for each |cffffffffEcho Fragment|r consumed.][]\r\n\r\n@ext:Haste does not decrease the duration but increases the total instances of damage.:ext@',
 'Deals $s1 damage in each of 10 instances over $d (more with haste).',
 '$?s92120[|cffd480ff扭曲法术|r\r\n][]分解一名敌人，在 $d 内分 10 跳造成伤害，每跳 $s1 点多彩伤害（急速会提高跳数）。此伤害起先缓慢，接近持续时间终点时逐渐加速。$?s92120[\r\n\r\n每消耗一枚|cffffffff回响碎片|r，伤害提高 $804455s1%。][]\r\n\r\n@ext:急速不会缩短持续时间，而是增加伤害的总跳数。:ext@',
 '在 $d 内分 10 跳造成伤害，每跳 $s1 点（急速会提高跳数）。'),
(804435,
 '|cFFC49A6CContinuum Spell|r\r\nEmpower Wand attacks to affect up to ${$m1-1} additional nearby enemies for 5 sec plus $/1000;804455s2 sec per |cffffffffEcho Fragment|r. \r\n\r\nAffected attacks deal less damage per additional enemy hit.\r\n\r\nCan only have 1 |cFFC49A6CContinuum|r spell active at a time.',
 NULL,
 '|cFFC49A6C连续法术|r\r\n强化魔杖攻击，使其最多额外影响 ${$m1-1} 名附近敌人，持续 5 秒，每消耗一枚|cffffffff回响碎片|r再加 $/1000;804455s2 秒。\r\n\r\n受影响的攻击每多命中一名敌人，伤害都会降低。\r\n\r\n同时只能有 1 个|cFFC49A6C连续|r法术生效。',
 NULL),
(804438,
 '|cFFC49A6CContinuum Spell|r\r\nEmpower your Wand attacks to deal an additional $804437s2% Ranged Weapon Damage plus ${$804437m1+$SP*0.25+$RAP*0.12} additional Arcane damage for 5 sec plus $/1000;804455s2 sec per |cffffffffEcho Fragment|r.\r\n\r\nCan only have 1 |cFFC49A6CContinuum|r spell active at a time.',
 NULL,
 '|cFFC49A6C连续法术|r\r\n强化你的魔杖攻击，使其额外造成 $804437s2% 远程武器伤害外加 ${$804437m1+$SP*0.25+$RAP*0.12} 点奥术伤害，持续 5 秒，每消耗一枚|cffffffff回响碎片|r再加 $/1000;804455s2 秒。\r\n\r\n同时只能有 1 个|cFFC49A6C连续|r法术生效。',
 NULL),
(806290,
 'Reduces |cffffffffEpoch|r''s healing by $s2%, increases its critical strike chance by $s3%, and |cffffffffEpoch|r now heals for an additional $s1% of the amount healed every sec for $560355d.\r\n\r\n@ext:Shares a cooldown with other |cffffffffAeon|r spells. Healing done by this ability cannot critically hit.:ext@',
 'Reduces |cffffffffEpoch|r''s healing by ${$w2}% and increases its critical strike chance by ${$w3}% and causes Epoch to heal for an additional $s1% of the amount healed every sec for $560355d.',
 '使|cffffffff纪元|r的治疗量降低 $s2%，暴击几率提高 $s3%，并且|cffffffff纪元|r现在会在 $560355d 内每秒额外治疗相当于治疗量 $s1% 的生命。\r\n\r\n@ext:与其他|cffffffff永世|r法术共享冷却。此技能造成的治疗不会暴击。:ext@',
 '使|cffffffff纪元|r的治疗量降低 ${$w2}%，暴击几率提高 ${$w3}%，并使其在 $560355d 内每秒额外治疗相当于治疗量 $s1% 的生命。'),
(806292,
 'Increases |cffffffffEpoch|r''s cast time by $s2%, healing done by $s3%, and |cffffffffEpoch|r now applies a damage absorption shield equal to $s1% of the amount healed plus ${$560374ppl1} for $560374d.\r\n\r\n@ext:Shares a cooldown with other |cffffffffAeon|r spells.:ext@',
 'Increases |cffffffffEpoch|r''s cast time by ${$w2}%, healing done by ${$w3}%, and causes it to apply a damage absorption shield equal to ${$w1}% of the amount healed plus ${$560374ppl1} for $560374d.',
 '使|cffffffff纪元|r的施法时间延长 $s2%，治疗量提高 $s3%，并且|cffffffff纪元|r现在会附加一个吸收伤害的护盾，吸收量等于治疗量的 $s1% 外加 ${$560374ppl1}，持续 $560374d。\r\n\r\n@ext:与其他|cffffffff永世|r法术共享冷却。:ext@',
 '使|cffffffff纪元|r的施法时间延长 ${$w2}%，治疗量提高 ${$w3}%，并使其附加一个吸收伤害的护盾，吸收量等于治疗量的 ${$w1}% 外加 ${$560374ppl1}，持续 $560374d。'),
(806312,
 'Using |cffffffffUnmake|r on an enemy affected by your |cffffffffTimerend|r now causes the enemy to erupt in a vortex of sand, dealing ${$806313m1+$806313ppl1+$SP*0.12} Chromatic Damage every $806313t1 sec to up to $806313i enemies for $806313d in an $806313a1 yd radius.',
 NULL,
 '对受到你的|cffffffff时光终结|r影响的敌人使用|cffffffff归无|r时，会使其在沙暴漩涡中爆开，在 $806313d 内每 $806313t1 秒对 $806313a1 码内最多 $806313i 名敌人造成 ${$806313m1+$806313ppl1+$SP*0.12} 点多彩伤害。',
 NULL);

-- End By leewheel
