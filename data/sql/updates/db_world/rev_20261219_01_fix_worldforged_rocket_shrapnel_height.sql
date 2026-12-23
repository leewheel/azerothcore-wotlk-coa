-- 2026.12.19 bug_249：冬泉/铁炉堡山地「火箭弹片」世界物件刷在半空（玩家反馈：物品在天上飘）
-- 物件：Rocket Shrapnel（entry 520703，loot 520703 -> item 824397），刷点 guid 6940973（map 0）
-- 位置：(-6158.7, 738.4, 380.532)，同区域地面参照物 z≈377.6~378.2（Banner 378.197 / Proximity Bomb 377.938 /
--       Crystal Shards 377.641），周边地形加权拟合平面在该点给出 378.36；原 z 高出地面约 2.1 码。
-- 修复：把该刷点 z 落回 378.40（略高于拟合地面，不沉入地表），其余坐标、朝向、刷新不变。
-- 幂等：只在原 z 偏高时修改。

UPDATE `gameobject`
SET `position_z` = 378.40
WHERE `guid` = 6940973
  AND `id` = 520703
  AND `map` = 0
  AND `position_z` BETWEEN 380.0 AND 381.0;
