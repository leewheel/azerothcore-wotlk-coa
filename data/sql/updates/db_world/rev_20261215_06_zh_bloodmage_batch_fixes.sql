-- 血法师（Bloodmage）第一批修复的 79 条技能说明汉化（coa_client_spell_description 中文列）
-- 上游 rev_20261213_01_bloodmage_batch_fixes.sql 只写了英文 Description / ToolTip，
-- 本服核心按语言下发：中文会话读 DescriptionChs / ToolTipChs，英文列保持上游原文不动。
-- 占位符 $s2 / $m1 / $AP / $d / $?s704115[…][] / @s:706654:0@ 与颜色代码一律原样保留。
-- 幂等：只 UPDATE 中文列（英文列由上游 SQL 建立，不覆盖）。
-- By leewheel 2026年12月15日

-- ==================== 1. 诅咒形态 · 打击（500123 等 10 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n打击敌人，造成 ${$m1+0+$AP*0.2+$SP*.2} 点物理伤害并产生怒气。'
WHERE `ID` IN (500123, 501671, 501672, 501673, 501674, 501675, 501676, 501677, 501678, 501679);

-- ==================== 2. 诅咒形态 · 撕咬（800156 等 10 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n撕咬敌人，造成 ${$m1+0+$AP*0.265+$SP*.265} 点物理伤害，并造成一层 |cffffffff撕咬伤口|r。@s:706654:0@'
WHERE `ID` IN (800156, 501695, 501696, 501697, 503613, 503614, 503615, 572549, 572550, 572551);

-- ==================== 3. 诅咒形态 · 横扫（500169 等 8 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n横扫附近的敌人，造成 ${$m1+0+$AP*.2+$SP*0.2} 点物理伤害。'
WHERE `ID` IN (500169, 500436, 500437, 500438, 500439, 500440, 500441, 500444);

-- ==================== 4. 诅咒形态 · 撕碎（804197 等 12 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n|cffffffff2 次充能，6 秒充能时间|r\r\n撕裂附近所有敌人，造成 ${$m1+$AP*0.11} 点暗影伤害，产生怒气并撕开它们的伤口，使其在 $d 内持续流血，共受到 ${($d*1000/$t2)*($m2+$AP*0.04)} 点暗影伤害。'
WHERE `ID` IN (804197, 503476, 503477, 503478, 503479, 503480, 503481, 503482, 503483, 503484, 503485, 503486);

-- ==================== 5. 诅咒形态 · 裂伤（800490 等 8 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n撕裂敌人，造成 $s2% 武器伤害外加 ${$m1+0} 点伤害。\r\n\r\n若敌人正在流血、生命值低于 35%，或你位于其背后，则每满足一个条件额外造成 $572280s1% 暗影伤害。'
WHERE `ID` IN (800490, 802463, 802464, 802465, 802466, 802467, 802468, 802469);

-- ==================== 6. 诅咒形态 · 灵魂嚎叫（500124 等 5 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n向附近敌人的灵魂发出嚎叫，造成 ${$m1+0+$AP*0.285} 点暗影伤害，并使其移动速度降低 $s2%，持续 $d。'
WHERE `ID` IN (500124, 501680, 501681, 501682, 501683);

-- ==================== 7. 诅咒形态 · 灵魂嚎叫（501684 等 3 条，数值不同） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n向附近敌人的灵魂发出嚎叫，使其移动速度降低 $s2%，持续 $d，并造成 ${$m1+0+$AP*0.258+$SP*0.368973} 点暗影伤害。'
WHERE `ID` IN (501684, 501685, 501686);

-- ==================== 8. 诅咒形态 · 跃击（500126） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n跃至敌人身后，造成 ${$m2+$ppl2} 点物理伤害，使其眩晕 $/1000;s3 秒，并产生 $/10;804864s1 点怒气。'
WHERE `ID` = 500126;

-- ==================== 9. 嘲讽（801957） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n嘲讽一个敌人，使其攻击你，持续 $d。'
WHERE `ID` = 801957;

-- ==================== 10. 群体嘲讽（800782） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n嘲讽 $a1 码内的附近敌人，迫使其攻击你，持续 $d。'
WHERE `ID` = 800782;

-- ==================== 11. 永恒决意（681190） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n使承受的所有伤害降低 $s2%，持续 $d。\r\n\r\n持续期间，受到会使你的生命值低于 10% 的伤害时，立刻为你恢复相当于最大生命值 $681189s1% 的生命值。此效果只能触发一次。'
WHERE `ID` = 681190;

-- ==================== 12. 狂野狂热（801962） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n激发你的永恒决意，持续 $d，使你陷入狂野的疯狂，近战攻击速度、最大生命值和受到的治疗提高 $s3%。'
WHERE `ID` = 801962;

-- ==================== 13. 狂暴（804811） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n进入狂暴，持续 $d。接下来的 6 次 |cffffffff血牙撕咬|r 的公共冷却时间和消耗降低 $s1%，并触发 |cffffffff暗翼召唤|r。@s:801958:0@'
WHERE `ID` = 804811;

-- ==================== 14. 黑暗激励（806177） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n发出一声黑暗的嚎叫激励盟友，使所有盟友免疫移动限制效果，持续 $d。'
WHERE `ID` = 806177;

-- ==================== 15. 邪恶嚎叫（804207） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a525031[|cffffffff][|cffff3232]需要诅咒形态|r\r\n发出一声邪恶的嚎叫，使你的最大生命值提高 $s1%，持续 $d。'
WHERE `ID` = 804207;

-- ==================== 16. 延长诅咒形态并打击（806212 等 7 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n使你当前的 |cffa966f0诅咒形态|r 延长 $/1000;s2 秒，并在 $d 内每 $t1 秒打击一次附近的敌人，每次造成 ${$m1+0+$AP*0.12} 点物理伤害。$?s704115[\r\n\r\n结束时，你前方的敌人受到 ${$806214m1+$806214ppl1+$AP*0.6} 点物理伤害。][]'
WHERE `ID` IN (806212, 807780, 807781, 807782, 807783, 807784, 807785);

-- ==================== 17. 冲锋撕咬（803388） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '$?a524861[|cffffffff][|cffff3232]需要诅咒形态|r\r\n冲向一个敌人，造成 ${$m1+0+$AP*.3} 点物理伤害，随后撕咬他，造成 ${$803389m1+$803389ppl1+$AP*.3} 点暗影伤害，并恢复所造成伤害的 50% 生命值。\r\n\r\n给敌人施放诅咒，使其受到你的伤害提高 $803391s1%，持续 $803391d。\r\n\r\n受 |cffffffff血牙撕咬|r 的加成影响。'
WHERE `ID` = 803388;

-- ==================== 18. 吸血鬼之吻（504275 等 7 条） ====================
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '诅咒一个敌人，使其流血，在 $d 内受到 $o1 点暗影伤害$?s680731[，并立即恢复你最大怒气的 $681031s1%][]。\r\n\r\n你对受到 |cffffffff吸血鬼之吻|r 影响的敌人造成的所有周期性伤害，都会以其 $681395s1% 的数值复制到该敌人身上。',
  `ToolTipChs` = '每 $t1 秒流血，受到 ${$m1+$ppl1+$SP*.32} 点暗影伤害。\r\n\r\n对目标造成的所有周期性伤害，都会以其 $681395s1% 的数值复制到目标身上。'
WHERE `ID` IN (504275, 504276, 504277, 504278, 504279, 504280, 504281);

-- ==================== 19. 物理易伤（707625，仅 ToolTip 有文字） ====================
UPDATE `coa_client_spell_description` SET
  `ToolTipChs` = '承受的物理伤害提高 $s1%。'
WHERE `ID` = 707625;

-- End By leewheel
