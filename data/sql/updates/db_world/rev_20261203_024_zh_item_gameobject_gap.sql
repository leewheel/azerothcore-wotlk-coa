-- 2026-12-03 物品名与物件名汉化：补齐最后漏掉的条目。
--
-- 物品 1 条：772724 Grunir's Marvelous Malt（格鲁尼尔的奇妙麦酒）
-- 物件 17 条：炸药壳、被偷的麦酒、灵质罐、神秘传送门、暗色深渊传送门、卡兹拉克神殿、
--            卡尔德罗斯神殿、菲拉斯传送门，以及若干布景道具（旗帜/灌木/花瓶）。
--   「unk」「0」这类无意义占位名不写入，避免把垃圾字符串翻成中文。
--
-- 只写 *_locale 表的 zhCN 行，不碰主表 enUS 列，英文客户端不受影响。
-- OEM 占位名（unk/0）跳过，不做翻译。
-- By leewheel 20261203

-- 一、物品
DELETE FROM `item_template_locale` WHERE `locale` = 'zhCN' AND `ID` = 772724;
INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`) VALUES
(772724, 'zhCN', '格鲁尼尔的奇妙麦酒');

-- 二、物件
DELETE FROM `gameobject_template_locale` WHERE `locale` = 'zhCN' AND `entry` IN
  (10004, 25427, 254000, 254079, 600526, 600527, 600531, 600532,
   978074, 978075, 978080, 978081, 978082);
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES
(10004,  'zhCN', '炸药壳'),
(25427,  'zhCN', '被偷的麦酒'),
(254000, 'zhCN', '灵质罐'),
(254079, 'zhCN', '神秘的传送门'),
(600526, 'zhCN', '暗夜精灵旗帜道具'),
(600527, 'zhCN', '灌木道具'),
(600531, 'zhCN', '花瓶道具'),
(600532, 'zhCN', '花瓶道具 2'),
(978074, 'zhCN', '通往污染之痕的传送门'),
(978075, 'zhCN', '卡兹拉克神殿'),
(978080, 'zhCN', '卡尔德罗斯神殿'),
(978081, 'zhCN', '通往菲拉斯的传送门'),
(978082, 'zhCN', '卡尔德罗斯神殿');

-- End By leewheel
