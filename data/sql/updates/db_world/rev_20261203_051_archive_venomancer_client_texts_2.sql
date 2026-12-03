-- 2026-12-03 归档：毒法师（29 号职业）技能提示第二批。
--
-- 依据老大 2026-12-02 的裁定 O-25（Venomancer ADR 0034）：
--   O-7（Q-v-1）寡妇之吻 504705（由 807600 通过 @s:504705:0@ 引用）：补 $ppl1，
--     让提示包含每级成长值（BaseLevel 10 之后每级 5.6；371 + 0.5 暗影法强 + 0.3 攻强，参考攻强 238 时为 442）。
--   O-7（Q-v-1）衰弱毒液 706000（由 钳制 704235 通过 @s:706000:0@ 引用）：
--     印成 ${-($706000ppl1+$706000m1)}（60 级时 234），与 805778 衰弱毒液的写法一致。
--   O-11（Q-v-5）窒息之盘 707234（由 707233 通过 @s:707234:0@ 引用，SpellDescriptionVariableID 182）用 $<scalingbp>；
--     腐朽 800910（SpellDescriptionVariableID 0，其 $<scalingbp> 渲染成 0）改为把 182 号变量内联展开、
--     用 $pl 表达，与 rev_20261115_16 的写法一致。
--   O-20（Q-v-12）腐蚀毒素 807243：修正笔误 $807242m1 -> $807342m1（腐蚀毒素的触发法术 807342）。
--
-- 本次归档按规则补齐中文（DescriptionChs / ToolTipChs），中文只写独立列。
--
-- By leewheel 20261203

DELETE FROM `coa_client_spell_description` WHERE `ID` IN (504705, 706000, 707234, 800910, 807243);

INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(504705,
 '|cff66ff66Applies 1 Brood Mark|r\r\nBite an enemy for ${$m1+$ppl1+$sps*.5+$AP*0.3} Shadow damage, increasing your haste by $804118s2% for $804118d. Scales with modifiers to |cffffffffVenom Fang|r.',
 NULL,
 '|cff66ff66施加 1 枚巢穴印记|r\r\n咬噬敌人，造成 ${$m1+$ppl1+$sps*.5+$AP*0.3} 点暗影伤害，并使你的急速提高 $804118s2%，持续 $804118d。受|cffffffff毒牙|r的加成影响。',
 NULL),
(706000,
 'Deals ${$706000m2+$706000ppl2+$SP*.125} Shadow Damage and reduces attack power by ${-($706000ppl1+$706000m1)}.',
 NULL,
 '造成 ${$706000m2+$706000ppl2+$SP*.125} 点暗影伤害，并使攻击强度降低 ${-($706000ppl1+$706000m1)}。',
 NULL),
(707234,
 'Launch a beam of webbing at an enemy, inflicting ${$m2*$<scalingbp>+$spn*0.12} Nature damage every $t2 sec for $d.\r\n\r\nAfter $d, if |cffffffffSpore|r is active on the target, drop a |cffffffffMushroom|R below them that will explode after 2 sec, dealing ${$504543m1*$<scalingbp>+$spn*.125} Nature damage to all enemies within $504543a1 yds.',
 NULL,
 '向敌人射出一道丝网，每 $t2 秒造成 ${$m2*$<scalingbp>+$spn*0.12} 点自然伤害，持续 $d。\r\n\r\n$d 之后，若目标身上有|cffffffff孢子|r，则在其下方种下一朵|cffffffff蘑菇|R，2 秒后爆炸，对 $504543a1 码内所有敌人造成 ${$504543m1*$<scalingbp>+$spn*.125} 点自然伤害。',
 NULL),
(800910,
 'Apply |cffffffffWilt|r and |cffffffffSpore|r to up to $i enemies at target location and drop a |cffffffffMushroom|r that will explode after 2 sec, dealing ${$504543m1*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$spn*.25} Nature damage to nearby enemies.',
 NULL,
 '为目标位置最多 $i 名敌人施加|cffffffff枯萎|r与|cffffffff孢子|r，并种下一朵|cffffffff蘑菇|r，2 秒后爆炸，对附近敌人造成 ${$504543m1*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$spn*.25} 点自然伤害。',
 NULL),
(807243,
 '|cffffffffWithering Venom|r now deals an additional ${$807342m1*$<scalingbp>+$sps*0.725} Shadow damage at the end of its duration.',
 NULL,
 '|cffffffff凋零毒液|r现在会在持续时间结束时额外造成 ${$807342m1*$<scalingbp>+$sps*0.725} 点暗影伤害。',
 NULL);

-- End By leewheel
