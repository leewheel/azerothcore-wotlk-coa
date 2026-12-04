-- By leewheel 20261204
-- 修复：尺鳞鱼人（9960784）从 z=10.208 的孤立三角导航网格小岛落到营地主导航网格 z=1.84
-- （mmtile 0004628），玩家可以接近它、它也能正常战斗。带位置范围保护，只改这一只。
-- End By leewheel
UPDATE `creature` SET `position_z` = 1.84 WHERE `guid` = 9960784 AND `id` = 164429 AND `position_z` BETWEEN 10.2 AND 10.22;
