-- 汉化：邪教徒「暮光投盾」的客户端描述与提示
-- 上游 rev_20261129_40_cultist_twilight_guardian_text.sql 只写了英文，本脚本覆盖为中文
-- 原文 Description: The first instance of damage dealt by Twilight Shieldtoss now shields you for $s1% of the damage dealt for $850002d.
-- 原文 ToolTip:     Damage dealt by Twilight Shieldtoss now shields you for ${$w1}% of the damage dealt for $850002d.
-- By leewheel 20261130

UPDATE `coa_client_spell_description`
SET `Description` = '|cFFFFFFFF暮光投盾|r 首次造成伤害时，会为你提供相当于该伤害 $s1% 的护盾，持续 $850002d。',
    `ToolTip` = '|cFFFFFFFF暮光投盾|r 造成的伤害会为你提供相当于该伤害 ${$w1}% 的护盾，持续 $850002d。'
WHERE `ID` = 704889;

-- End By leewheel
