-- By leewheel 20261204
-- 修复：下层黑石塔 督军沃姆沙拉（9568）的脱战半径（#14588）
-- 他的房间离出生点超过 50 码，在房间里打着打着就会脱战重置。
-- 半径扩到 125 码，覆盖整个房间。
-- End By leewheel
DELETE FROM `coa_boss_leash` WHERE `entry` = 9568;
INSERT INTO `coa_boss_leash` (`entry`, `radius`, `target`) VALUES
(9568, 125, 0);
