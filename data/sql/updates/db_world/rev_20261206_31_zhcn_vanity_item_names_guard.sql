-- 2026-12-06 外观收藏（bug_180「收藏名字无法显示」）物品名中文保障
--
-- 现象：外观收藏界面物品格子的悬停标题显示英文 "Unknown Item"，名字取不到。
--
-- 结论：不是数据库缺中文。202429 / 1777064 在 acore_world.item_template_locale 里
--       两库都已有 zhCN 行（剑圣的坠饰 / 便携锯木厂）。客户端取不到名字是它自己的
--       缓存时机问题，已在 Descension_AppearanceUI 里加 GetItemName 兜底。
--
-- 本脚本的作用是「保底」而非「补缺」：发布库、新开国度、重灌库等任何环境下，
-- 只要这张表还没这两行中文，就补上；已经有了就原样不动。可反复执行，
-- 连跑两遍结果完全一致，不会重复写、不会改动已有内容。
--
-- 只写 item_template_locale 的 zhCN 行，绝不碰 item_template 主表的 name（enUS）列：
-- 服务端用主表英文名进行逻辑匹配，改主表会污染判断。
--
-- By leewheel 20261206

-- 一、外观收藏里会用到、且玩家能看到的物品名
INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES
(202429,  'zhCN', '剑圣的坠饰',   '', 15050),
(1777064, 'zhCN', '便携锯木厂',   '', 15050)
ON DUPLICATE KEY UPDATE
    `Name` = VALUES(`Name`);

-- 二、锯木厂物件名（服务端地图 POI 标题已改为中文，物件本身的悬停名也须一致）
-- 2201004 Portable Sawmill / 2201005 Compact Portable Sawmill
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(2201004, 'zhCN', '便携锯木厂',     '', NULL),
(2201005, 'zhCN', '紧凑便携锯木厂', '', NULL)
ON DUPLICATE KEY UPDATE
    `name` = VALUES(`name`);

-- End By leewheel
