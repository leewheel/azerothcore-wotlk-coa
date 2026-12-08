-- 2026-12-08 野蛮人（Barbarian，职业 12）客户端技能说明中文补写。
--
-- 背景：上游 rev_20261208_26（原 rev_20261207_02_barbarian_client_texts）新建 14 条
-- coa_client_spell_description，只写 Description / ToolTip，DescriptionChs 留空。
-- 库中原本这 14 个 ID 无行（不是清掉既有中文），但中文客户端会因此退回英文说明。
-- 本文件排在其后执行，只补 DescriptionChs，保留上游英文原文与所有占位符、@ext: 标记。
-- 采用 UPDATE，重复执行不产生新行、不改变英文原文。
--
-- By leewheel 2026年12月8日

UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300882;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300884;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300885;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300886;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以野蛮之怒咆哮，使附近小队和团队成员的敏捷提高 $s1 点，持续 $d。' WHERE `ID` = 300887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff先祖之击|r与|cffffffff碾碎|r造成的伤害现在受你的力量加成，额外造成相当于你力量值 30% 的伤害。' WHERE `ID` = 560446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 807976;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 806888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 806889;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 806890;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 806891;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人的腿部投掷你的远程武器，造成 $s1% 的远程武器伤害外加 ${$m2} 点伤害，并使其移动速度降低 $s3%，持续 $d。\r\n\r\n@ext:与其他|cffffffff长矛|R:共用一个冷却时间。:ext@' WHERE `ID` = 806892;

-- End By leewheel
