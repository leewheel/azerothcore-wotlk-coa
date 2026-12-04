-- By leewheel 20261204
-- 修复：黑石深渊 霍克将军（9033）的脱战半径（#14536）
-- 他的大厅离出生点超过 55 码，在大厅里打着打着就会脱战重置。
-- 半径扩到 85 码，覆盖整个大厅。
-- End By leewheel
DELETE FROM `coa_boss_leash` WHERE `entry` = 9033;
INSERT INTO `coa_boss_leash` (`entry`, `radius`, `target`) VALUES
(9033, 85, 0);
