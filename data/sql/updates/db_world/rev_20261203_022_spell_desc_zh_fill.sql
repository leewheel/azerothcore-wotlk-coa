-- 2026-12-03 技能说明中文回填（第二步）：把 93 条真补译落回表里。
--
-- 021 把 4,451 条冗余中文从 Description 清掉时，把这 93 行整行也删了（它们的中文就在 Description 里）。
-- 本脚本按两类补回：
--   A 类 78 条：DBC 有英文原文 -> Description 填英文、DescriptionChs 填中文；
--   B 类 15 条：DBC 英文描述本来就是空的（坐骑类技能）-> Description 留空，只填 DescriptionChs。
--
-- 效果：英文客户端看 A 类的英文、B 类留空（原样），中文客户端两类都看中文。
-- 幂等：按主键 INSERT ... ON DUPLICATE KEY UPDATE，可重复执行。
-- By leewheel 20261203

INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`) VALUES
(300300, 'Periodic or channeled damage dealt now has a $h% chance to curse your target, applying |cffffffffMind Rot|r.@s:560714:0@', NULL, '你造成的周期性或引导伤害现在有 $h% 的几率使目标染上|cffffffff心灵腐烂|r。@s:560714:0@'),
(300307, 'Reaching 60 |cffcfa6ffInsanity|r increases your damage dealt by $573285s1% for $573285d.', NULL, '达到 60 点|cffcfa6ff疯狂|r时，你造成的魔法伤害提高 $573285s1%，持续 $573285d。'),
(365384, 'Bound to Morgwena''s Will', NULL, '受缚于莫格温娜的意志'),
(413116, 'Awards 250 Runes of Ascension.

4 Silver Marks of War will upgrade into 1 Golden Mark of War.', NULL, '获得 250 枚堕落符文。  4 枚银色战争印记可升级为 1 枚金色战争印记。'),
(413117, 'Awards 1000 Runes of Ascension.', NULL, '获得 1000 枚堕落符文。'),
(500576, 'Summons 1 |cffffffffSpectral Scythe|r for each |CffffffffReaped Soul|r active, which attack a nearby enemy for $d.$?s301986[ For the duration, damage dealt by |cffffffffSoul Strike|r is increased by $301986s1%.][]

Striking enemies with |cffffffffSoul Strike|r causes the |cFFFFFFFFSpectral Scythe|r to attack that enemy and 5 nearby enemies. Damage dealt this way redirects the threat to you.

Consumes |cff5ee2ffReaped Souls|r and |cff5ee2ffSoul Infusion|r.', NULL, '每激活一个|cffffffff收割之魂|r，召唤1把|cffffffff幽灵之镰|r，攻击附近一名敌人，造成$d点伤害。$?s301986[在持续期间，|cffffffff灵魂打击|r造成的伤害提高$301986s1%。][] 用|cffffffff灵魂打击|r攻击敌人时，会使|cFFFFFFFF幽灵之镰|r攻击该敌人及其附近5名敌人。以此方式造成的伤害会将仇恨转移至你身上。 消耗|cff5ee2ff收割之魂|r和|cff5ee2ff灵魂灌注|r。'),
(500940, 'Command your pet to shred up to $i enemies within $504669a1 yds, causing them to bleed, dealing ${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.05)} Physical damage over $504669d.', NULL, '命令你的宠物撕裂 $504669a1 码内最多 $i 名敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.05)} 点物理伤害。'),
(502725, 'Command your pet to shred up to $i enemies within $504670a1 yds, causing them to bleed, dealing ${($504670d*1000/$504670t1)*($504670m1+$504670ppl1+$AP*0.05)} Physical damage over $504670d.', NULL, '命令你的宠物撕裂 $504670a1 码内最多 $i 名敌人，使其流血，在 $504670d 内造成 ${(($504670d*1000/$504670t1)+1)*($504670m1+$504670ppl1+$AP*0.05)} 点物理伤害。'),
(502726, 'Command your pet to shred up to $i enemies within $504671a1 yds, causing them to bleed, dealing ${($504671d*1000/$504671t1)*($504671m1+$504671ppl1+$AP*0.05)} Physical damage over $504671d.', NULL, '命令你的宠物撕裂 $504671a1 码内最多 $i 名敌人，使其流血，在 $504671d 内造成 ${(($504671d*1000/$504671t1)+1)*($504671m1+$504671ppl1+$AP*0.05)} 点物理伤害。'),
(502727, 'Command your pet to shred up to $i enemies within $504672a1 yds, causing them to bleed, dealing ${($504672d*1000/$504672t1)*($504672m1+$504672ppl1+$AP*0.05)} Physical damage over $504672d.', NULL, '命令你的宠物撕裂 $504672a1 码内最多 $i 名敌人，使其流血，在 $504672d 内造成 ${(($504672d*1000/$504672t1)+1)*($504672m1+$504672ppl1+$AP*0.05)} 点物理伤害。'),
(502728, 'Command your pet to shred up to $i enemies within $504673a1 yds, causing them to bleed, dealing ${($504673d*1000/$5046731)*($504673m1+$504673ppl1+$AP*0.05)} Physical damage over $504673d.', NULL, '命令你的宠物撕裂 $504673a1 码内最多 $i 名敌人，使其流血，在 $504673d 内造成 ${(($504673d*1000/$504673t1)+1)*($504673m1+$504673ppl1+$AP*0.05)} 点物理伤害。'),
(502729, 'Command your pet to shred up to $i enemies within $504674a1 yds, causing them to bleed, dealing ${($504674d*1000/$504674t1)*($504674m1+$504674ppl1+$AP*0.05)} Physical damage over $504674d.', NULL, '命令你的宠物撕裂 $504674a1 码内最多 $i 名敌人，使其流血，在 $504674d 内造成 ${(($504674d*1000/$504674t1)+1)*($504674m1+$504674ppl1+$AP*0.05)} 点物理伤害。'),
(502730, 'Command your pet to shred up to $i enemies within $504675a1 yds, causing them to bleed, dealing ${($504675d*1000/$504675t1)*($504675m1+$504675ppl1+$AP*0.05)} Physical damage over $504675d.', NULL, '命令你的宠物撕裂 $504675a1 码内最多 $i 名敌人，使其流血，在 $504675d 内造成 ${(($504675d*1000/$504675t1)+1)*($504675m1+$504675ppl1+$AP*0.05)} 点物理伤害。'),
(502731, 'Command your pet to shred up to $i enemies within $504676a1 yds, causing them to bleed, dealing ${($504676d*1000/$504676t1)*($504676m1+$504676ppl1+$AP*0.05)} Physical damage over $504676d.', NULL, '命令你的宠物撕裂 $504676a1 码内最多 $i 名敌人，使其流血，在 $504676d 内造成 ${(($504676d*1000/$504676t1)+1)*($504676m1+$504676ppl1+$AP*0.05)} 点物理伤害。'),
(502732, 'Command your pet to shred up to $i enemies within $504684a1 yds, causing them to bleed, dealing ${($504684d*1000/$504684t1)*($504684m1+$504684ppl1+$AP*0.05)} Physical damage over $504684d.', NULL, '命令你的宠物撕裂 $504684a1 码内最多 $i 名敌人，使其流血，在 $504684d 内造成 ${(($504684d*1000/$504684t1)+1)*($504684m1+$504684ppl1+$AP*0.05)} 点物理伤害。'),
(502733, 'Command your pet to shred up to $i enemies within $504669a1 yds, causing them to bleed, dealing ${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.08)} Physical damage over $504669d.', NULL, '命令你的宠物撕裂 $504669a1 码内最多 $i 名敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.08)} 点物理伤害。'),
(534803, 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.', NULL, '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。'),
(534804, 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.', NULL, '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 移动中可使用。'),
(534805, 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.', NULL, '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。'),
(534806, 'Engrave a fire rune into your palm, your next direct damaging spell deals $s1% bonus damage as Fire. Lasts for $d.

Usable while moving.', NULL, '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。 可在移动时使用。'),
(537218, '|cFF66DDFFLevel 20 Passive|r
Teaches you |cffffffffPrimal Weapons|r which when used will grant you a bonus based on whether you use one-handed weapons or two-handed weapons.@s:801242:0@@s:704098:0@', NULL, '|cFF66DDFF等级20 被动|r 教你|cffffffff原始武器|r，使用后将根据你使用单手武器还是双手武器提供不同的增益效果。@s:801242:0@@s:704098:0@'),
(557325, 'Teleport to an enemy, summon a decoy beneath them, and mark them for $d. Dealing melee damage to them adds a stack to this effect, up to $u stacks.

Reactivating this ability within $557326d deals ${$557328m1+$AP*.55} Physical damage to your target, increased by $s3% for each stack on the target, and then teleports you back to your decoy.

Usable while in |cffffffffElude|r.', NULL, '传送到一名敌人身边，在其脚下召唤一个诱饵，并标记该目标，持续 $d。对其造成近战伤害会为此效果叠加一层，最多 $u 层。  在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$AP*.55} 点自然伤害，目标每层标记使伤害提高 $s3%，随后将你传送回诱饵处。  可在 |cffffffff闪避|r 状态下使用。'),
(557328, 'Reactivating this ability within $557326d deals ${$557328m1+$557328ppl1+$AP*0.55} Physical damage to your target, increased by $557325s3% for each stack of |cFFFFFFFFOutmaneuver|r, and then teleports you back to your decoy.', NULL, '在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$557328ppl1+$AP*0.55} 点自然伤害，每层 |cFFFFFFFF智胜|r 使伤害提高 $557325s3%，随后将你传送回诱饵处。'),
(570200, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(570201, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(570202, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(570203, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(570204, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(570205, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(574360, 'While active, doubles the damage dealt and mana gained from consuming |cff66ccffScattered Stars|r.@s:804716:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@', NULL, '激活时，消耗|cff66ccff散落星辰|r造成的伤害和获得的法力值翻倍。@s:804716:0@ @ext:与其他|cffffffff架势|r共享冷却时间。:ext@'),
(680275, 'Ranged auto attacks deal an additional ${$m3+$AP*0.15)} Shadow Damage.', NULL, '远程自动攻击额外造成 ${$m3+$RAP*0.15} 点暗影伤害。'),
(681130, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681420, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681421, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681422, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681423, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681424, 'Throw a hammer at an enemy$?s680405[ and up to $x nearby enemies,][] dealing ${$m1+0+$spn*0.355+$AP*0.155} Physical damage and stunning them for $d.', NULL, '向一名敌人投掷战锤$?s681435[，并波及最多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害并使其昏迷 $d。'),
(681479, 'Increases your Stamina by $s1% and causes |cffffffffEarth''s Rage|r to stack 1 additional times.', NULL, '使你的耐力提高 $s1%，并使 |cffffffff大地之怒|r 额外叠加 2 次。'),
(705450, 'Using |cffffffffHoundmaster''s Call|r summons $800768s1 |cffffffffLesser Shadow Hound|r for $803886d that leaps at the target and deals ${$706332m2+($pl*2)} Shadow damage.', NULL, '使用 |cffffffff驯犬者之召|r 召唤 $800768s1 只 |cffffffff小暗影猎犬|r，持续 $803886d。它会扑向目标并连击两次，每次造成 ${0.3*($706332m2*315/225*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$RAP*0.55+$pl*2)} 点暗影伤害。'),
(707752, 'For the next $704772d, you mount a |cFFFFFFFFWarsaber|r, increasing your movement speed by $704772s2%.

While on the saber, casting does not dismount you and you cannot be slowed.', NULL, '在接下来的$704772d内，你骑乘一匹|cFFFFFFFF战刃豹|r，移动速度提高$704772s2%。 骑乘战刃豹时，施法不会使你下坐骑，且你无法被减速。'),
(712434, 'Increases the damage of your next |cFFFFFFFFGlacial Impact|r by $s1% for $d, stacking $u times.

Reaching 10 stacks causes your next |cFFFFFFFFGlacial Impact|r to critically strike for 50% increased damage.', NULL, '使你下一次|cFFFFFFFF冰川冲击|r的伤害提高$s1%，持续$d，可叠加$u层。 达到10层时，你的下一次|cFFFFFFFF冰川冲击|r将造成爆击，伤害提高50%。'),
(800077, 'Damage dealt by |cffffffffWild Strike|r, |cffffffffFlank|r and |cffffffffQuills|r will now tear into enemies, causing them to bleed for $801472o1 Physical damage over $801472d, stacking $801472u times.

Damage dealt by |cffffffffQuills|r now spreads your periodic effects to $560965i enemies within $560965a yds and extends their duration by $/1000;561161s1 sec.', NULL, '|cffffffff野性打击|r、|cffffffff侧翼|r 与 |cffffffff毒刺|r 造成的伤害会撕裂敌人，使其在 $801472d 内流血，受到 ${$801472o1+$RAP*0.045*4} 点自然伤害，可叠加 $801472u 次。  |cffffffff毒刺|r 造成的伤害现在会把你施加的持续伤害效果扩散到 $560965a 码内的 $560965i 名敌人，并将其持续时间延长 $/1000;561161s1 秒。'),
(800260, 'Ranged abilities fire a poisoned arrow, dealing $500104o1 Nature damage over $500104d, stacks $500104u times.

Only 1 |cffffffffQuiver|r may be active at a time.

@ext:Shares a cooldown with other |cffffffffQuivers|r.:ext@', NULL, '远程技能会射出毒箭，在 $500104d 内造成 ${$500104o1+$RAP*0.03*5} 点自然伤害，可叠加 $500104u 次。  同一时间只能激活 1 个 |cffffffff箭袋|r。  @ext:与其他 |cffffffff箭袋|r 共享冷却时间。:ext@'),
(800346, 'Throw down a |cffffffffStandard of Supremacy|r for $d, increasing the critical damage of Physical attacks by party members within $500299a1 yds by $500299s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff至高战旗|r，持续$d，使$500299a1码范围内的队伍成员物理攻击的暴击伤害提高$500299s1%。 @ext:同时只能激活1面|cffffffff旗帜|r。:ext@'),
(802273, 'Command your |cffffffffShadow Hounds|r to leap upon an enemy target, dealing two strikes for ${$706332m2*$<scalingbp>2+$RAP*0.35} Shadow damage.', NULL, '命令你的 |cffffffff暗影猎犬|r 扑向敌方目标，连击两次，造成 ${($706332m2+90)*$<scalingbp>+$RAP*0.55} 点暗影伤害。'),
(802678, 'Burn an enemy for ${($d*1000/$T1)*($m1+0+$SP*.05)} Shadowflame Damage over $d, stacking $u times.', NULL, '灼烧敌人，在 $d 内造成 ${($d*1000/$T1)*($802678m1+$802678ppl1+$SP*.05)} 点暗影烈焰伤害，最多叠加 $u 次。'),
(803160, 'Heals up to $i friendly party or raid members within $a1 yards of the target for ${$m1+0+$SP*0.14+$AP*0.08}.', NULL, '为目标 $a1 码内最多 $i 名友方小队或团队成员恢复 $?s803844[${$803844m1+$SP*0.35}][${$803159m1+$SP*0.35}] 点生命。'),
(803768, 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.', NULL, '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。'),
(803769, 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.', NULL, '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与类似效果共享冷却时间。'),
(803770, 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.', NULL, '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。'),
(803771, 'Create $s1 |cffffffffBone Reliquaries|r that restores $803767s1% of your missing health.

Allies may only use a |cffffffffBone Reliquary|r once per minute. Shares a cooldown with similar effects.', NULL, '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。 盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。'),
(803772, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。'),
(803774, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。'),
(803775, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。'),
(803776, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。'),
(803777, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。'),
(803778, 'Create $s1 |cffffffffFrozen Reliquary|r that restores $803773s1% of your missing mana.

Allies may only use a |cffffffffFrozen Reliquary|r once per minute.', NULL, '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。 盟友每分钟只能使用一次|cffffffff冰封圣物|r。'),
(803887, 'Melee and ranged auto attacks now have a $h% chance to apply |cff66ccffScattered Stars|r and deal ${$m2+0+0.1*$spa+0.07*$AP} Arcane damage.@s:804378:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@', NULL, '近战和远程自动攻击现在有 $h% 的几率施加 |cff66ccff散落星辰|r，并造成 ${$m2+0+0.1*$spa+0.07*$AP} 点奥术伤害。@s:804378:0@ @ext:与其他 |cffffffff架势|r 共享冷却时间。:ext@'),
(803888, 'Melee and ranged auto attacks now have a $h% chance to apply |cff66ccffScattered Stars|r and deal ${$m2+0+0.1*$spa+0.07*$AP} Arcane damage.@s:804378:0@

@ext:Shares a cooldown with other |cffffffffAspects|r.:ext@', NULL, '近战和远程自动攻击现在有$h%的几率施加|cff66ccff散落星辰|r，并造成${$m2+0+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@ @ext:与其他|cffffffff架势|r共享冷却时间。:ext@'),
(803931, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501538m3+$501538ppl3+$AP*0.04} Physical damage every $501538T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501538T3秒受到${$501538m3+$501538ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@'),
(803933, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501540m3+$501540ppl3+$AP*0.04} Physical damage every $501540T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d。范围内的附近敌人每$501540T3秒受到${$501540m3+$501540ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff旌旗|r。:ext@'),
(803934, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501541m3+$501541ppl3+$AP*0.04} Physical damage every $501541T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501541T3秒受到${$501541m3+$501541ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@'),
(803935, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501542m3+$501542ppl3+$AP*0.04} Physical damage every $501542T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501542T3秒受到${$501542m3+$501542ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@'),
(803937, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501544m3+$501544ppl3+$AP*0.04} Physical damage every $501544T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501544T3秒受到${$501544m3+$501544ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同时只能激活1面|cffffffff战旗|r。:ext@'),
(803938, 'Throw down a |cffffffffStandard of Valiance|r for $d, nearby enemies within the area take ${$501545m3+$501545ppl3+$AP*0.04} Physical damage every $501545T3 sec and their movement speed is slowed by $800629s1%.

@ext:Only 1 |cffffffffStandard|r can be active at a time.:ext@', NULL, '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501545T3秒受到${$501545m3+$501545ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。 @ext:同一时间只能激活1面|cffffffff战旗|r。:ext@'),
(804192, 'Auto attacks have a $h% chance to deal an additional ${$m3*$<scalingbp>+$AP*0.15} Shadow Damage. Lasts $d.', NULL, '自动攻击有 $h% 的几率额外造成 ${$m3*$<scalingbp>+$RAP*0.15} 点暗影伤害。持续 $d。'),
(805410, 'Deals Weapon Damage plus ${$m1+0+$SP*.15}.', NULL, '造成武器伤害外加 ${$m1+0+$SP*0.3} 点伤害。'),
(806068, 'Increases movement speed by ${$m1}% and haste by ${$m2}% for $d, stacking $u times.', NULL, '使移动速度提高 ${$m1}%，近战急速提高 ${$m2}%，持续 $d，可叠加 $u 次。'),
(806118, 'Bring down the light of An''she down at the target location for $d.

While inside, allies receive $s3% increased healing from all sources and enemies take $s1% increased damage from you and are struck by a |cffffffffSolar Flare|R every $t2 sec.@s:807175:0@', NULL, '在目标位置召唤安舍之光，持续$d。 在光芒范围内，友方受到的所有治疗效果提高$s3%，敌方受到你造成的伤害提高$s1%，并且每$t2秒会被一道|cffffffff太阳耀斑|R击中。@s:807175:0@'),
(806382, 'Channeling |cffffffffSatiate|r now heals all allies within $807219a1 yds for ${$807219m1+$807219ppl1+$bh*.2} every $807124T2 sec for $807219d.', NULL, '引导|cffffffff满足|r时，每 $807124T2 秒为 $807219a1 码内所有友方恢复 ${$807219m1+$807219ppl1+$bh*.2} 点生命，持续 $804275d。'),
(807364, 'Unleash 6 quick shots across $d, each dealing $807527s1% Ranged Weapon Damage plus ${$807527m2+$807527ppl2} Physical damage and generating $/10;521228s1 Rage. and $521228s2% maximum mana.

Usable while moving.', NULL, '在 $d 内连续射出 6 发快速射击，每发造成 $807527s1% 远程武器伤害 + ${45+$807527ppl2+$RAP*0.25} 点物理伤害，并产生 $/10;521228s1 点怒气与 $521228s2% 最大法力值。'),
(807547, 'Direct damage taken or direct healing taken by you generates 1 |cFFFF9800Solar Power|r and heals the nearest nearby ally equal to $807750s1% of the amount.

|cffffffffFulfillment|r: Doubles the amount of healing done.

@ext:Only 1 |cffffffffVow|r can be active at a time.:ext@', NULL, '你受到的直接伤害或直接治疗产生1点|cFFFF9800太阳能量|r，并为最近的一名盟友恢复相当于$807750s1%治疗量的生命值。 |cffffffff完成|r：使治疗效果翻倍。 @ext:同时只能激活1个|cffffffff誓言|r。:ext@'),
(809937, 'Creates a |cffffffffDreamway|r to |cFFFFFFFFBough Shadow|r in Duskwood, allowing party and raid members to teleport there. Lasts $d.', NULL, '开启一条通往暮色森林 |cFFFFFFFF暮光林地|r 的 |cffffffff梦境之路|r，队伍与团队成员可传送至此。持续 $d。'),
(809938, 'Creates a |cffffffffDreamway|r to |cFFFFFFFFBough Shadow|r in The Hinterlands, allowing party and raid members to teleport there. Lasts $d.', NULL, '开启一条通往辛特兰 |cFFFFFFFF塞拉丹|r 的 |cffffffff梦境之路|r，队伍与团队成员可传送至此。持续 $d。'),
(9726361, 'Your Warrior abilities that do not cost mana can be used in Cat Form without leaving it.', NULL, '你的战士技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。'),
(9726362, 'Your Druid abilities that do not cost mana can be used in Cat Form without leaving it.', NULL, '你的德鲁伊技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。'),
(9726363, 'Your Rogue abilities that do not cost mana can be used in Cat Form without leaving it.', NULL, '你的盗贼技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。'),
(9726364, 'Your Death Knight abilities that do not cost mana can be used in Cat Form without leaving it.', NULL, '你的死亡骑士技能中不消耗法力的部分，可以在不脱离豹形态的情况下使用。'),
(26332, '', NULL, '召唤或解散一只口须触手。 地面速度 40%、60%、100%。'),
(43880, '', NULL, '召唤或解散拉姆斯登的迅捷战羊。 地面速度 40%、60%、100%。'),
(43883, '', NULL, '召唤或解散租来的赛跑山羊。 地面速度 40%、60%、100%。'),
(44824, '', NULL, '召唤或解散一只飞行驯鹿。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(44825, '', NULL, '召唤或解散一只飞行驯鹿。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(71343, '', NULL, '召唤或解散爱情火箭。 地面速度 40%、60%、100%。'),
(71344, '', NULL, '召唤或解散爱情火箭。 地面速度 40%、60%、100%。'),
(71345, '', NULL, '召唤或解散爱情火箭。 地面速度 40%、60%、100%。'),
(71346, '', NULL, '召唤或解散爱情火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(71349, '', NULL, '召唤或解散爱情火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(75957, '', NULL, '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(75972, '', NULL, '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(76154, '', NULL, '召唤或解散 X-53 型观光火箭。此坐骑可以飞行。 地面速度 40%、60%、100%。'),
(574154, '', NULL, '|cffffffff消耗$704518s1%的最大法力值|r 治疗盟友$?s704518[ ${$m1+$C*0.1*4+$SP*0.5}][]点生命值，数值受最大法力值影响。'),
(805644, '', NULL, '在敌人周围生成一片回春星域，持续 $d，每 $t1 秒为 $a1 码内最多 $i 名友方恢复 ${$m1*$<scalingbp>+$BH*0.08} 点生命。')
ON DUPLICATE KEY UPDATE
  `Description`    = VALUES(`Description`),
  `DescriptionChs` = VALUES(`DescriptionChs`);

-- End By leewheel
