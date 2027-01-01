-- By leewheel 20270102
-- bug_353：修补翠绿斗篷（物品 521001）无法拾取
-- 根因：世界铸造拾取点 GO 90551「悬挂的毛皮」（guid 6942022，泰达希尔 map 1）
--       position_z=1322.12 低于地形高度 1323.518，埋地 1.398 码（placement_check 实测
--       zMinusTerrain=-1.398），玩家无法右键拾取。与 bug_349（拾取点埋地/悬空）同族。
-- 修复：仅提升 position_z 到地形高度 1323.518（zMinusTerrain 归零，与相邻贴地
--       拾取点参照一致）；x/y/朝向/旋转均正常，不动。守卫式幂等，可重复执行。
-- End By leewheel

UPDATE `gameobject`
SET `position_z` = 1323.518
WHERE `guid` = 6942022
  AND `id` = 90551
  AND `map` = 1
  AND `ScriptName` = 'worldforged_pickup'
  AND ABS(`position_z` - 1322.12) < 0.001;

SELECT ROW_COUNT() AS changed_6942022;
-- End By leewheel
