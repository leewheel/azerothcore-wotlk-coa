-- By leewheel 20261204
-- 修复：塔伦米尔 酒馆二楼 塔洛（2770，guid 15534）原本站在衣柜里。
-- 重建后的衣柜 M2 没有碰撞，放置用的射线检测没碰到它，所以人卡在柜子里。
-- 移到报告者指出的同一房间内的位置。
-- End By leewheel
UPDATE `creature` SET `position_x` = 17.5, `position_y` = -948.5, `position_z` = 63.3 WHERE `guid` = 15534 AND `id` = 2770;
