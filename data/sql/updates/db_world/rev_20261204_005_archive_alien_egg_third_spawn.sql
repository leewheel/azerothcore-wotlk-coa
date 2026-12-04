-- 修复：异星卵（4821）第三个刷新点
-- 任务在千针石林标了两个搜索区域，但原来的两个刷新点都在第一个区域，
-- 第二个区域里一枚卵都没有。按 pfQuest / Questie 的记录，在第二个区域中心
-- （37.6, 56.1）补第三枚，刷新时间与状态沿用现有两枚。
--
-- By leewheel 20261204

DELETE FROM `gameobject` WHERE `guid` = 9004821 AND `id` = 175565;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(9004821, 175565, 1, 400, 0, 1, 1, -5612.0, -2087.4, -64.09, 0, 0, 0, 0, 1, 300, 100, 1);

-- End By leewheel
