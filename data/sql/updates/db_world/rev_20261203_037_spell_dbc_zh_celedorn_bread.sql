-- 魔导师瑟勒多恩（Magister Celedorn，164315）的面包任务链任务法术补中文名。
-- 这 5 条是本轮上游合并新带进来的记录，spell_dbc 里只有英文名、zhCN 槽为空。
-- 中文名统一采用「瑟勒多恩的面包：<受赠者>」，受赠者名取自 creature_template_locale：
--   Aldaria 阿尔达莉亚(164318) / Sylana 赛拉娜(164319) / Findan 芬丹(164320) / Remmos 雷莫斯(164321)
--   Credit 为任务计数法术，玩家不可见，译作「凭证」。
-- 只写 zhCN 槽，绝不碰 enUS —— 服务端与机器人都用 enUS 取名施法。
--
-- By leewheel 20261203

UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '瑟勒多恩的面包：阿尔达莉亚' WHERE `ID` = 9978010;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '瑟勒多恩的面包：赛拉娜' WHERE `ID` = 9978011;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '瑟勒多恩的面包：芬丹' WHERE `ID` = 9978012;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '瑟勒多恩的面包：雷莫斯' WHERE `ID` = 9978013;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '瑟勒多恩的面包：凭证' WHERE `ID` = 9978014;

-- End By leewheel
