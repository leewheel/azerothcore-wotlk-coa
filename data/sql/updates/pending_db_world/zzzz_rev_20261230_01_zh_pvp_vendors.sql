-- 2026-12-30 合并上游：PvP 赛季 1 商人分阶段（rev_20261228_70/71/72）新增 NPC 与对话选项的简体中文
-- 只写 zhCN 语言行，不动英文原文；先删后插，幂等
-- 文件名以 zzzz_ 开头，确保排在同日 z_rev_ 英文源文件之后执行
-- By leewheel 20261230

-- 1) 新荣誉军需官名称与头衔（沿用 48053 / 49053 的既有译名）
DELETE FROM `creature_template_locale` WHERE `entry` IN (9948054, 9949054) AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(9948054, 'zhCN', '索恩中尉', '荣誉军需官', 12340),
(9949054, 'zhCN', '科尔加什队长', '荣誉军需官', 12340);

-- 2) 对话菜单选项（保留原文本的 |T...|t 图标前缀，只译图标后的文字）
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` IN (9948054, 9949054, 9948066, 9949066) AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`, `BoxText`) VALUES
(9948054, 0, 'zhCN', '|TInterface/ICONS/inv_bannerpvp_02:40:40:-22:0|tPvP 奖励', NULL),
(9948054, 1, 'zhCN', '|TInterface/ICONS/achievement_legionpvp7tier1:40:40:-22:0|t预备阶 - 下士的 PvP 装备', NULL),
(9948054, 2, 'zhCN', '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t一阶 - PvP 饰品', NULL),
(9948054, 3, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t二阶 - PvP 装备', NULL),
(9948054, 4, 'zhCN', '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t二阶 - PvP 饰品', NULL),
(9948054, 5, 'zhCN', '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲', NULL),
(9948054, 6, 'zhCN', '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器', NULL),
(9948054, 7, 'zhCN', '|TInterface/ICONS/inv_jewelry_trinketpvp_01:40:40:-22:0|t传承 PvP 饰品', NULL),
(9949054, 0, 'zhCN', '|TInterface/ICONS/inv_bannerpvp_01:40:40:-22:0|tPvP 奖励', NULL),
(9949054, 1, 'zhCN', '|TInterface/ICONS/Achievement_LegionPvP6Tier1:40:40:-22:0|t预备阶 - 步兵的 PvP 装备', NULL),
(9949054, 2, 'zhCN', '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t一阶 - PvP 饰品', NULL),
(9949054, 3, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t二阶 - PvP 装备', NULL),
(9949054, 4, 'zhCN', '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t二阶 - PvP 饰品', NULL),
(9949054, 5, 'zhCN', '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲', NULL),
(9949054, 6, 'zhCN', '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器', NULL),
(9949054, 7, 'zhCN', '|TInterface/ICONS/inv_jewelry_trinketpvp_02:40:40:-22:0|t传承 PvP 饰品', NULL),
(9948066, 0, 'zhCN', '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励', NULL),
(9948066, 1, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_01:40:40:-22:0|t一阶 - 中士的 PvP 装备', NULL),
(9948066, 2, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t二阶 - 队长的 PvP 装备', NULL),
(9949066, 0, 'zhCN', '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励', NULL),
(9949066, 1, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_01:40:40:-22:0|t一阶 - 队长的 PvP 装备', NULL),
(9949066, 2, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t二阶 - 百夫长的 PvP 装备', NULL);

-- End By leewheel
