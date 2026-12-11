-- 2026.12.11 上游巫猎客户端技能说明第 3 批汉化（coa_client_spell_description）
--
-- 上游 rev_20261210_40_venomancer_client_texts_3.sql 把两条说明写成了英文，
-- 玩家在技能书与浮动提示上直接看得到，所以补这一份中文：
--   712459 强效剧毒信息素：原文沿用了单体版本「所有小队与团队成员」，实际是 9 码半径的团队范围；
--   800910 枯萎（天赋 706956 存在时最多 10 个目标）：保留 $?s706956[10][$i] 条件语法与 ${...} 公式。
-- 所有 $a1 / $s1 / $d / $i / $?s…[…] / ${…} / |cffffffff|r 占位符原样保留，不改任何数值。
-- 本文件不改上游 SQL 本体，只在其后覆盖中文文本。
-- By leewheel 20261211

DELETE FROM `coa_client_spell_description` WHERE `ID` IN (712459, 800910);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`) VALUES
(712459, '使 $a1 码内所有小队与团队成员的法术强度提高 $s1 点，持续 $d。', NULL),
(800910, '对目标位置最多 $?s706956[10][$i] 名敌人施加 |cffffffff枯萎|r 与 |cffffffff孢子|r，并留下一朵 |cffffffff蘑菇|r，2 秒后爆炸，对附近的敌人造成 ${$504543m1*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$spn*.25} 点自然伤害。', NULL);

-- End By leewheel
