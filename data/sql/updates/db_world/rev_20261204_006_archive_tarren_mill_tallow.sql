-- 修复：塔伦米尔 酒馆里的塔洛（2770）
-- 重建后的塔伦米尔酒馆二楼，塔洛站在衣柜里面：衣柜 M2 没有碰撞，
-- 摆放用的射线检测穿了过去。把他挪到同房间里举报人站的位置。
--
-- By leewheel 20261204

UPDATE `creature` SET `position_x` = 17.5, `position_y` = -948.5, `position_z` = 63.3 WHERE `guid` = 15534 AND `id` = 2770;

-- End By leewheel
