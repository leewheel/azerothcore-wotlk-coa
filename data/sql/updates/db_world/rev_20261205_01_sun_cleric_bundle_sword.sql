-- By leewheel 20261206
-- 日牧师职业束：把误放进来的「星界权威」换成「无私载魂者之刃」。
-- 源文件取上游 rev_20261205_01，改为幂等写法；英文槽修复保持上游原样，
-- 中文槽同步改名，避免玩家在游戏里看到与物品本身不一致的旧名字。
USE `acore_world`;

DELETE FROM `item_loot_template` WHERE `Entry` = 2615025 AND `Item` IN (106562, 175248);
INSERT INTO `item_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`)
SELECT 2615025, 175248, 0, 100, 0, 1, 0, 1, 1
WHERE NOT EXISTS (SELECT 1 FROM `item_loot_template` l WHERE l.`Entry` = 2615025 AND l.`Item` = 175248);

UPDATE `item_template`
SET `description` = REPLACE(`description`, '- Astral Authority', '- Selfless Bearer''s Blade')
WHERE `entry` = 2615025;

UPDATE `item_template_locale`
SET `description` = REPLACE(`description`, '- 星界权威', '- 无私载魂者之刃')
WHERE `id` = 2615025 AND `locale` = 'zhCN';
-- End By leewheel
