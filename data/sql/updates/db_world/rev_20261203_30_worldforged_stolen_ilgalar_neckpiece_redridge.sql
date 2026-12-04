-- By leewheel 20261204
-- 修复：「被盗的伊尔加拉尔护符」（6941149）回到 #4964 在游戏里的原始位置：
-- 赤脊山 湖畔镇。rev_20261016_90 曾把它挪到 1203 码外的暮色森林，
-- 落在了 6941150 已经占着的逆风小道与赤脊山 27.9/15.0 的重叠点上。
-- End By leewheel
UPDATE `gameobject` SET `position_x` = -9589.347656, `position_y` = -2609.628906, `position_z` = 57.942394
WHERE `guid` = 6941149 AND `id` = 90258
  AND `position_x` BETWEEN -10115.9 AND -10114.9 AND `position_y` BETWEEN -1528.3 AND -1527.3;
