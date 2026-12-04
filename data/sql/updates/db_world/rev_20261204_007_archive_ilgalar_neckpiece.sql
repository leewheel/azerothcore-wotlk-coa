-- 修复：被盗的伊尔加拉尔项链（6941149）回到赤脊山
-- 它本该在赤脊山永望湖（#4964 的实际位置），之前的脚本把它挪了 1203 码
-- 到暮色森林，和另一枚（6941150）挤在逆风小道同一个点上。
--
-- By leewheel 20261204

UPDATE `gameobject` SET `position_x` = -9589.347656, `position_y` = -2609.628906, `position_z` = 57.942394
WHERE `guid` = 6941149 AND `id` = 90258
  AND `position_x` BETWEEN -10115.9 AND -10114.9 AND `position_y` BETWEEN -1528.3 AND -1527.3;

-- End By leewheel
