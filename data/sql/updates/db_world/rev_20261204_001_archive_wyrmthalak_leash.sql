-- 修复：下层黑石塔 督军沃姆沙拉（9568）的脱战半径
-- 他房间超出出生点 50 码，原来在房间里打着打着就脱战重置。
-- 半径扩到 125 码，覆盖整个房间。
--
-- By leewheel 20261204

DELETE FROM `coa_boss_leash` WHERE `entry` = 9568;
INSERT INTO `coa_boss_leash` (`entry`, `radius`, `target`) VALUES
(9568, 125, 0);

-- End By leewheel
