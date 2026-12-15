-- 法力莓派「饱足」增益（19732）技能文本中文列（coa_client_spell_description）
-- 上游 rev_20261214_4808_manaberry_pie_well_fed_text.sql 只写了英文 Description / ToolTip，
-- 本服核心按语言下发：中文会话读 DescriptionChs / ToolTipChs，英文列保持上游原文不动。
-- 占位符 $s1 / ${$m3+0} / $t3 / $d / $s3 原样保留。
-- 幂等：只 UPDATE 中文列（英文列由上游 SQL 建立，不覆盖）。
-- By leewheel 2026年12月15日

UPDATE `coa_client_spell_description` SET
  `DescriptionChs` = '耐力和精神提高 $s1。每 $t3 秒恢复 ${$m3+0} 点法力值，持续 $d。',
  `ToolTipChs` = '耐力和精神提高 $s1。法力回复提高 $s3。'
WHERE `ID` = 19732;

-- End By leewheel
