-- 修复两个 CoA 贸易物品的显示 ID 与客户端 Item.dbc 不一致的问题。
--
-- 现象：服务端启动时 Errors.log 报
--   Item (Entry: 90636) does not have a correct display id (3419), must be 80425.
--   Item (Entry: 90637) does not have a correct display id (4126), must be 80424.
-- 核心在 Item.EnforceDBCAttributes 打开时会读 Item.dbc 并自动纠正，但日志留 ERROR，
-- 且错位的 displayid 让物品在客户端没有正确图标（玩家反馈 90637 无图标）。
--
-- 依据：直接读服务端 ClientData/dbc/Item.dbc 实证：
--   90636 Class 7 Subclass 10 Material 4 DisplayInfoID 80425 InventoryType 0 Sheathe 0
--   90637 Class 7 Subclass 10 Material 4 DisplayInfoID 80424 InventoryType 0 Sheathe 0
-- 只改 displayid，其它字段库内已与 DBC 一致（Errors.log 未报其它字段）。
-- 带原值条件，重复执行不改变已修正的数据。
--
-- By leewheel 2026年12月9日

UPDATE `item_template` SET `displayid` = 80425 WHERE `entry` = 90636 AND `displayid` = 3419;
UPDATE `item_template` SET `displayid` = 80424 WHERE `entry` = 90637 AND `displayid` = 4126;

-- End By leewheel
