-- 死灵法师「无脑狂热」（Mindless Fury）技能文本中文列（coa_client_spell_description）
-- 上游 rev_20261214_15657_necromancer_mindless_fury_haste_text.sql 只写了英文 Description / ToolTip，
-- 本服核心按语言下发：中文会话读 DescriptionChs / ToolTipChs，英文列保持上游原文不动。
-- 占位符 $805786s2 / $805786d / $805786u / ${$w2} 与颜色代码原样保留。
-- 幂等：只 UPDATE 中文列（英文列由上游 SQL 建立，不覆盖）。
-- By leewheel 2026年12月15日

-- 805674 天赋：施放 |cffffffff活化|r 或 |cff90ee90命令|r 法术现在使你的急速提高 $805786s2%，持续 $805786d，最多叠加 $805786u 次。
UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '施放 |cffffffff活化|r 或 |cff90ee90命令|r 法术现在使你的急速提高 $805786s2%，持续 $805786d，最多叠加 $805786u 次。'
WHERE `ID` = 805674;

-- 805786 增益：急速提高 ${$w2}%。
UPDATE `coa_client_spell_description` SET
  `ToolTipChs` = '急速提高 ${$w2}%。'
WHERE `ID` = 805786;

-- End By leewheel
