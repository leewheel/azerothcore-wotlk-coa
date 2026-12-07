-- 2026-12-08 Runemaster（符文师）与 Witch Hunter（女巫猎人）客户端技能说明中文补写。
--
-- 背景：上游 rev_20261208_13（符文之刃充能说明）与 rev_20261208_17（暗影风暴/诺克提斯之刃平衡）
-- 都是 DELETE 后只 INSERT (ID, Description, ToolTip)，会把本服已存在的 DescriptionChs 一并清空
-- （520278 / 802280 / 680612 原本都有中文），中文说明会退回 Spell.dbc 的 zhCN 槽或英文原文。
-- 本文件排在上述两个文件之后执行，只补 DescriptionChs，可重复执行。
--
-- 逐条对照上游英文：
--   707141/707143..707148/573444..573447 符文之刃：3 次充能、5 秒充能时间，伤害系数未变，只需补中文。
--   520278 暗影风暴：治疗量由「所造成伤害的 25%」改为「100%，上限为最大生命值的 25%」。
--   802280/680612..680615 诺克提斯之刃：治疗量由 70% 恢复为 80%。
--   （520277 上游删除后未重新插入，为让 DBC 原文生效，本文件不补它。）
--
-- By leewheel 2026年12月8日

INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`) VALUES
(707141,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707143,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707144,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707145,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707146,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707147,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(707148,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(573444,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(573445,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(573446,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(573447,
 '|cffffffff3 Charges, 5 sec recharge|r\r\nSlice an enemy with a rune-etched blade, dealing ${$m1+0+$SP*0.3+$AP*0.3} Elemental Damage.',
 NULL,
 '|cffffffff3 次充能，5 秒充能时间|r\r\n用符文蚀刻之刃斩击敌人，造成 ${$m1+0+$SP*0.3+$AP*0.3} 点元素伤害。'),
(520278,
 'Deals ${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08} Shadow damage to enemies within $a1 yds and heals you for 100% of the damage dealt, up to 25% of your maximum health.',
 NULL,
 '对 $a1 码内的敌人造成 ${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08} 点暗影伤害，并为你恢复所造成伤害的 100%，上限为你最大生命值的 25%。'),
(802280,
 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 80% of the damage dealt.',
 NULL,
 '打击敌人，造成 $s2% 的武器伤害外加 ${$m1+0} 点伤害（随招架等级提升），并为你恢复所造成伤害的 80%。'),
(680612,
 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 80% of the damage dealt.',
 NULL,
 '打击敌人，造成 $s2% 的武器伤害外加 ${$m1+0} 点伤害（随招架等级提升），并为你恢复所造成伤害的 80%。'),
(680613,
 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 80% of the damage dealt.',
 NULL,
 '打击敌人，造成 $s2% 的武器伤害外加 ${$m1+0} 点伤害（随招架等级提升），并为你恢复所造成伤害的 80%。'),
(680614,
 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 80% of the damage dealt.',
 NULL,
 '打击敌人，造成 $s2% 的武器伤害外加 ${$m1+0} 点伤害（随招架等级提升），并为你恢复所造成伤害的 80%。'),
(680615,
 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 80% of the damage dealt.',
 NULL,
 '打击敌人，造成 $s2% 的武器伤害外加 ${$m1+0} 点伤害（随招架等级提升），并为你恢复所造成伤害的 80%。')
ON DUPLICATE KEY UPDATE `DescriptionChs` = VALUES(`DescriptionChs`);

-- End By leewheel
