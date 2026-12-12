-- By leewheel 20261212
-- 世界锻造成品「龙族女族长披风」土堆（赤脊山脉，guid 6940377）悬空约 0.19 码。
-- 原因：该刷点四元数带 11.5 度倾斜（rotation0 / rotation1 非零），用的是墓地土堆模型且模板 size 只有 0.3，
--       缩放后模型接地裙边仅 0.166 码，倾斜令一侧翘离地面 0.26 码，透视下就是一道缝。
-- 修法：朝向归正为纯竖轴旋转（保留原朝向 4.44036 弧度），Z 落到实测地面 130.106，与原版土堆埋深比例一致。
-- 幂等：仅当 rotation0 仍带倾斜分量时才更新，重复执行匹配 0 行。
-- End By leewheel
UPDATE `gameobject`
SET `rotation0` = 0, `rotation1` = 0, `rotation2` = 0.796457, `rotation3` = -0.604695, `position_z` = 130.106
WHERE `guid` = 6940377 AND `id` = 90280 AND `map` = 0
  AND `position_x` BETWEEN -9021.94 AND -9021.74
  AND `position_y` BETWEEN -2508.45 AND -2508.25
  AND ABS(`rotation0`) > 0.001;
