-- 2026.12.12 上游时空法师「时空恢复」buff 文本汉化（coa_client_spell_description）
--
-- 上游 rev_20261211_11_chronomancer_temporal_restoration_buff_text.sql 只写了英文
-- Description / ToolTip，玩家在技能书与 buff 浮动提示上直接看得到。
-- 本文件补齐中文列 DescriptionChs / ToolTipChs（核心按语言下发 StringsZh），
-- 英文列保持上游原文不动；$d / $s1 / $s2 / $?s574312[…] / ${…} 占位符与公式原样保留。
-- By leewheel 20261212

DELETE FROM `coa_client_spell_description` WHERE `ID` = 680456;
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(680456,
 'Surround yourself with restorative magic for $d, allows $s2% of your mana regeneration to continue during combat and increases your mana regeneration by $s1% of your Spirit.',
 '$?s574312[${$s2*(100+$574312s1)/100}][$s2]% of your mana regeneration continues in combat. Mana regeneration increased by $?s574312[${$s1*(100+$574312s1)/100}][$s1]% of your Spirit.',
 '以恢复魔法环绕自身，持续 $d。战斗中仍能继续获得 $s2% 的法力回复，并使你的法力回复提高相当于精神 $s1% 的数值。',
 '$?s574312[${$s2*(100+$574312s1)/100}][$s2]% 的法力回复在战斗中继续生效。法力回复提高相当于精神 $?s574312[${$s1*(100+$574312s1)/100}][$s1]% 的数值。');

-- End By leewheel
