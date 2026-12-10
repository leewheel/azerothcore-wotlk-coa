-- By leewheel 20261210
-- 阿肯城废墟战场（BattlemasterListId 836）的中文补全。
--
-- 【背景】本次核心更新新增了「阿肯城废墟」这个数据驱动的夺旗战场（地图 1911），
--   以及开场喊话、战场大门名字、GM 命令 `.ctfbattleground`。这些文本全是英文：
--   玩家开战时会看到英文喊话，地图上大门的名字是英文，GM 用命令时提示也是英文。
--
-- 【做法】只写 locale 表 / 本地化表，绝不碰 enUS 主表（铁律）：
--   开战喊话     -> broadcast_text_locale（9991911 / 9991912）
--   战场大门名字 -> gameobject_template_locale（9991911）
--   GM 命令帮助  -> command.help（这张表没有 locale 版，直接写中文，与 rev_20261207_01 一致）
--
-- 【译文口径】
--   Akhen City Ruins  阿肯城废墟
--   capture-the-flag  夺旗
--   battlemaster      战场指挥官
--
-- 幂等：DELETE 后 INSERT / UPDATE，重复执行结果一致。
-- End By leewheel

-- 一、开战喊话（一分钟 / 三十秒）
DELETE FROM `broadcast_text_locale` WHERE `ID` IN (9991911, 9991912) AND `locale` = 'zhCN';
INSERT INTO `broadcast_text_locale` (`ID`, `locale`, `MaleText`, `FemaleText`, `VerifiedBuild`) VALUES
(9991911, 'zhCN', '阿肯城废墟的战斗将在 1 分钟后开始。', '', 0),
(9991912, 'zhCN', '阿肯城废墟的战斗将在 30 秒后开始，做好准备！', '', 0);

-- 二、战场大门的中文名
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9991911 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(9991911, 'zhCN', '阿肯城废墟大门', '', 0);

-- 三、GM 命令的中文帮助
DELETE FROM `command` WHERE `name` IN ('ctfbattleground enable', 'ctfbattleground disable', 'ctfbattleground list');
INSERT INTO `command` (`name`, `security`, `help`) VALUES
('ctfbattleground enable', 3, '用法：.ctfbattleground enable $战场指挥官列表ID\r\n让玩家可以排队进入该数据驱动的夺旗战场（若该行允许，还会把它加入随机战场），直到下次重启。'),
('ctfbattleground disable', 3, '用法：.ctfbattleground disable $战场指挥官列表ID\r\n停止该数据驱动的夺旗战场接受排队，并把它从随机战场中移除，直到下次重启。'),
('ctfbattleground list', 3, '用法：.ctfbattleground list\r\n列出所有数据驱动的夺旗战场，以及各自是否已启用。');

-- End By leewheel
