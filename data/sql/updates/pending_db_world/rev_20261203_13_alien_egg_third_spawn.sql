-- By leewheel 20261204
-- 修复：异星卵（4821，#10126）第三个刷新点
-- 任务在千针石林标了两个搜索区，但原来的两枚卵（175565，guid 17196/17197）都在第一个区，
-- 第二个区一枚都没有。pfQuest / Questie（WotLK 数据）在 37.6, 56.1 记有第三枚，
-- 经 WorldMapArea 61 换算正是第二个任务区域的中心。刷新时间、动画与状态沿用现有两枚。
-- End By leewheel
DELETE FROM `gameobject` WHERE `guid` = 9004821 AND `id` = 175565;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(9004821, 175565, 1, 400, 0, 1, 1, -5612.0, -2087.4, -64.09, 0, 0, 0, 0, 1, 300, 100, 1);
