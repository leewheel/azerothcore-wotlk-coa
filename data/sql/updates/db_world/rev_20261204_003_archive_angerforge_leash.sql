-- 修复：黑石深渊 霍克将军（9033）的脱战半径
-- 他大厅超出出生点 55 码，原来在厅内打着打着就脱战重置。
-- 半径扩到 85 码，覆盖整个大厅。
--
-- By leewheel 20261204

DELETE FROM `coa_boss_leash` WHERE `entry` = 9033;
INSERT INTO `coa_boss_leash` (`entry`, `radius`, `target`) VALUES
(9033, 85, 0);

-- End By leewheel
