-- 2026-12-30 合并上游：死神（Reaper）12 条技能客户端说明的中文列（DescriptionChs / ToolTipChs）
-- 英文原文由 z_rev_20261227_10~12、z_rev_20261228_01~05、z_rev_20261229_02 写入，中文只写独立列
-- 术语取自 patch-ZZN 正本 Spell.dbc 的 zhCN 槽：收割之魂 / 灵魂灌注 / 灵魂打击 / 灵魂碎片 /
-- 受难之魂 / 恐惧觉醒 / 幽灵之力 / 活魂护甲 / 屠戮 / 死亡安魂曲 / 灭绝 / 精华束缚者 / 灵魂夺取者
-- 文件名以 zzzz_ 开头，确保排在同日 z_rev_ 英文源文件之后执行
-- By leewheel 20261230

-- 680337 强化形态（加强形态新数值：伤害降低 25%、招架 25%）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '进入强化形态，持续$d，产生$/10;359505s1点符文能量，使承受的所有伤害降低 25%，并使你的招架几率提高 25%。', `ToolTipChs` = '承受的伤害降低 25%。招架几率提高 25%。' WHERE `ID` = 680337;

-- 500631 失落圣物匣（近战技能发射灵魂箭矢）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将 |cff5ee2ff收割之魂|r 存入你的武器，并将其能量转化为 |cFFFFFFFF灵魂箭矢|r。\r\n\r\n在 6 秒内，你每次使用近战技能都会向被击中的敌人及其前方 15 码内的所有敌人发射一发 |cFFFFFFFF灵魂箭矢|r，每 0.5 秒最多一次，造成 ${$500627m1*$<scalingbp>+$AP*.4} 点暗影冰霜伤害。未使用的 |cFFFFFFFF灵魂箭矢|r 会在持续时间结束前自行发射。\r\n\r\n消耗 |cff5ee2ff收割之魂|r 和 |cff5ee2ff灵魂灌注|r。', `ToolTipChs` = NULL WHERE `ID` = 500631;

-- 92147 折磨者（额外一枚受难之魂充能）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF10 级被动|r\r\n消耗 |cFFFFFFFF灵魂灌注|r 现在使 |cFFFFFFFF受难之魂|r 的冷却时间缩短 $/1000;504558s1 秒。\r\n\r\n拥有 3 枚 |cff5ee2ff收割之魂|r 时使用 |cFFFFFFFF受难之魂|r，可额外获得 1 次充能。', `ToolTipChs` = NULL WHERE `ID` = 92147;

-- 804671 / 807886 幽灵之力（护甲穿透改为按百分比提高）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的总力量提高 $s1%，并使你的总护甲穿透提高其数值的 $s2%。', `ToolTipChs` = NULL WHERE `ID` IN (804671, 807886);

-- 704356 灵魂夺取者（恐惧觉醒减冷却 + 收割命中降低）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff恐惧觉醒|r 造成的伤害现在使 |cFFFFFFFF受难之魂|r 的冷却时间缩短 $/1000;582751s1 秒。|cffffffff收割|r 现在使敌人的攻击有 1% 的几率未命中你，持续 8 秒，最多叠加 9 次。', `ToolTipChs` = NULL WHERE `ID` = 704356;

-- 706784 黑暗灵魂（40 级被动，含活魂护甲新段落）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF40 级被动|r\r\n使你的耐力提高，数值相当于你的护甲穿透等级（不计入 |cffffffff幽灵之力|r 的加成）。\r\n\r\n|cffffffff活魂护甲|r\r\n你的过量治疗会将游离的灵魂碎片束缚在你的躯体上，让每一次攻击都使你的生命更加坚韧。\r\n\r\n你的收割者技能与 |cffffffff幽灵守卫|r 所造成的过量治疗的 25% 会加入你的最大生命值，持续 25 秒。每次获得的加成都拥有独立的持续时间。\r\n\r\n此奖励生命值不能超过你护甲穿透百分比所对应的最大生命值，也不会提高基于最大生命值或已损失生命值的治疗效果。', `ToolTipChs` = NULL WHERE `ID` = 706784;

-- 560919 / 800437 精华束缚者（改为窃取力量并提高生命上限、降低目标攻强）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff灵魂打击|r 现在窃取目标的部分力量，持续 $800436d，并以更高的数值赋予你。\r\n\r\n在相同持续时间内，你的最大生命值提高 3%，目标的攻击强度降低 10%。', `ToolTipChs` = NULL WHERE `ID` = 560919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '', `ToolTipChs` = '攻击强度降低 10%。' WHERE `ID` = 800437;

-- 500523 屠戮（横扫）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff5ee2ff产生 1 枚收割之魂|r\r\n挥舞你的镰刀扫过一整圈，对 $a1 码内最多 $i 名敌人造成相当于 |cffffffff灵魂打击|r 全额伤害的暗影伤害。\r\n\r\n为你恢复相当于一次 |cffffffff灵魂打击|r 的治疗量，并且每命中一名敌人，额外恢复 |cffffffff灵魂打击|r 治疗量的 10%。\r\n\r\n每命中一名敌人，产生 1 枚 |cFFFFFFFF灵魂碎片|r 和 $/10;359019s1 点符文能量。', `ToolTipChs` = NULL WHERE `ID` = 500523;

-- 573289 死亡的安魂曲（计数器）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '', `ToolTipChs` = '叠加至 $u 层时，将灵魂打击转化为屠戮。' WHERE `ID` = 573289;

-- 704193 灭绝（50 级被动）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF50 级被动|r\r\n每第 6 次施放 |cffffffff灵魂打击|r，你的下一次 |cffffffff灵魂打击|r 在 15 秒内变为 |cffffffff屠戮|r。@s:500523:0@', `ToolTipChs` = '每第 6 次施放 |cffffffff灵魂打击|r，你的下一次 |cffffffff灵魂打击|r 在 15 秒内变为 |cffffffff屠戮|r。@s:500523:0@' WHERE `ID` = 704193;

-- End By leewheel
