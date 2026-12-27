-- By leewheel 20261227 修复 living 国度钓鱼报错：
--   Fishable areaId 188 are not properly defined in `skill_fishing_base_level`.
-- area 188 = Shadowglen（幽影谷，Teldrassil 141 的新手子区域）；同主城 141 的基准技能为 -70，
-- 仅当 row 缺失时补齐，不覆盖既有值。
-- End By leewheel

INSERT INTO `skill_fishing_base_level` (`entry`, `skill`)
SELECT 188, -70
WHERE NOT EXISTS (SELECT 1 FROM `skill_fishing_base_level` WHERE `entry` = 188);
