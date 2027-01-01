-- By leewheel 20270101
-- bug_349 P2-7（第二期清单三）：104 条 zhCN 道具名仍是英文，其中 17 组 Ascension 自定义饰品
-- （每组 6 个物品等级，ID 段 9418001~9418166）共 102 条按玩家 Malfurion 第二期修复清单定名补录；
-- 另 2 条【PH】占位记录按玩家说明保持不动。幂等：仅当现名仍为英文原名时更新，可重复执行。
-- End By leewheel

UPDATE `item_template_locale` SET `Name` = '守护者暗影罩纱' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418001 AND 9418006 AND `Name` = 'Shroud of the Guardian''s Shadow';
UPDATE `item_template_locale` SET `Name` = '幽灵守望者斗篷' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418011 AND 9418016 AND `Name` = 'Cloak of the Spectral Watch';
UPDATE `item_template_locale` SET `Name` = '塔楼守望者披肩' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418021 AND 9418026 AND `Name` = 'Mantle of the Tower Warden';
UPDATE `item_template_locale` SET `Name` = '麦迪文的阅读斗篷' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418031 AND 9418036 AND `Name` = 'Medivh''s Reading Cloak';
UPDATE `item_template_locale` SET `Name` = '寂静档案馆披肩' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418041 AND 9418046 AND `Name` = 'Shawl of the Quiet Archive';
UPDATE `item_template_locale` SET `Name` = '最后学徒的披风' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418051 AND 9418056 AND `Name` = 'Drape of the Last Apprentice';
UPDATE `item_template_locale` SET `Name` = '破印指环' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418061 AND 9418066 AND `Name` = 'Band of the Broken Seal';
UPDATE `item_template_locale` SET `Name` = '裂隙术士之戒' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418071 AND 9418076 AND `Name` = 'Ring of the Rift Sorcerer';
UPDATE `item_template_locale` SET `Name` = '陨坑先锋印戒' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418081 AND 9418086 AND `Name` = 'Signet of the Crater Vanguard';
UPDATE `item_template_locale` SET `Name` = '狮心守望者指环' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418091 AND 9418096 AND `Name` = 'Loop of the Lionhearted Warden';
UPDATE `item_template_locale` SET `Name` = '肯瑞托壁垒戒指' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418101 AND 9418106 AND `Name` = 'Kirin Tor Bulwark Ring';
UPDATE `item_template_locale` SET `Name` = '护石指环' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418111 AND 9418116 AND `Name` = 'Wardstone Ring';
UPDATE `item_template_locale` SET `Name` = '不眠者之链' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418121 AND 9418126 AND `Name` = 'Chain of the Unwaking';
UPDATE `item_template_locale` SET `Name` = '梦思吊坠' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418131 AND 9418136 AND `Name` = 'Pendant of the Dreaming Mind';
UPDATE `item_template_locale` SET `Name` = '屠梦者护符' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418141 AND 9418146 AND `Name` = 'Amulet of the Dreamslayer';
UPDATE `item_template_locale` SET `Name` = '门槛结界颈环' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418151 AND 9418156 AND `Name` = 'Choker of the Threshold Ward';
UPDATE `item_template_locale` SET `Name` = '德尔温的坠盒' WHERE `locale` = 'zhCN' AND `ID` BETWEEN 9418161 AND 9418166 AND `Name` = 'Delwyn''s Locket';
