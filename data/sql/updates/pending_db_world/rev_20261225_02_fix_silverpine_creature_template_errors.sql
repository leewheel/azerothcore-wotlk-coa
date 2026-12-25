-- By leewheel 20261225
-- 修复经典任务恢复带入的三条生物模板错误（幂等，可重复执行）
-- 1) 254962 Lilly's Device 使用显示 ID 407284，客户端 DBC 有该显示但缺 creature_model_info 行
-- 2) 254967 Gilnean Villager 已去掉 UNIT_NPC_FLAG_GOSSIP，但残留 gossip_menu_id 254967
-- 3) 254961 Lilly Device Dummy 的 faction 为 0（客户端 Faction.dbc 无此阵营），改为中立 35

INSERT INTO `creature_model_info`
    (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`, `VerifiedBuild`)
VALUES (407284, 0.3, 1.5, 2, 0, 0)
ON DUPLICATE KEY UPDATE `BoundingRadius` = VALUES(`BoundingRadius`), `CombatReach` = VALUES(`CombatReach`);

UPDATE `creature_template` SET `gossip_menu_id` = 0 WHERE `entry` = 254967 AND `gossip_menu_id` <> 0;

UPDATE `creature_template` SET `faction` = 35 WHERE `entry` = 254961 AND `faction` = 0;
-- End By leewheel
