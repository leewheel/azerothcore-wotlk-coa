-- 2026-12-03 归档：剥皮小刀可放入衣橱并让同伴自动剥皮。
-- 来源：原 rev_20261202_00_skinpeeler_bag_knife.sql（一直留在 pending_db_world 未归档）。
-- 原文的物品描述是英文，本次按规则同时补上 zhCN 描述。
--
-- 背景：这件物品改为「可装备在衣橱里、让同伴自动为你剥皮」的功能件，
-- 同时本身也能当剥皮小刀用，携带时 +10 剥皮技能。
--
-- By leewheel 20261203

UPDATE `item_template`
SET `subclass` = 14,
    `BagFamily` = 8,
    `TotemCategory` = 166,
    `description` = 'Can be equipped in the Wardrobe to allow your companions to automatically skin creatures for you. Also serves as a skinning knife and grants +10 Skinning while carried.'
WHERE `entry` = 190191;

DELETE FROM `item_dbc` WHERE `ID` = 190191;
INSERT INTO `item_dbc` (`ID`, `ClassID`, `SubclassID`, `Sound_Override_Subclassid`, `Material`, `DisplayInfoID`, `InventoryType`, `SheatheType`)
VALUES (190191, 2, 14, -1, 1, 41688, 13, 3);

-- 中文描述
DELETE FROM `item_template_locale` WHERE `ID` = 190191 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`) VALUES
(190191, 'zhCN', NULL, '可装备在衣橱中，让你的同伴自动为你剥皮。同时也可当作剥皮小刀使用，携带时剥皮技能 +10。');

-- End By leewheel
