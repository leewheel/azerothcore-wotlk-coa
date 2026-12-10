-- By leewheel 20261210
-- 任务 175190《索格林的伤口》四条线索物件的中文名。
--
-- 【背景】本次核心更新给任务 175190 补了 4 个可查看的线索物件（原本只有「收集线索」的计数，
--   地图上没有任何可交互的东西，任务做不完）。这 4 个物件的名字写的是英文，
--   玩家走到跟前看到的交互提示是英文。
--
-- 【做法】只写 gameobject_template_locale 的 zhCN 行，绝不碰 gameobject_template 主表的 name（铁律）。
--
-- 【译文口径】
--   Guild Orders        公会命令
--   Shadowburn Ledger   暗燃账簿
--   Dun Kazad Shipment  杜恩卡兹货单
--   Thane's Seal        领主印记
--
-- 幂等：DELETE 后 INSERT，重复执行结果一致。
-- End By leewheel

DELETE FROM `gameobject_template_locale` WHERE `entry` IN (2302012, 2302013, 2302014, 2302015) AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(2302012, 'zhCN', '公会命令', '查看', 0),
(2302013, 'zhCN', '暗燃账簿', '查看', 0),
(2302014, 'zhCN', '杜恩卡兹货单', '查看', 0),
(2302015, 'zhCN', '领主印记', '查看', 0);

-- End By leewheel
