-- 2026-12-03 补齐 spell_dbc 里 2 条缺中文名的技能。
-- 之前统计「4,098 个有名字的技能里有 4,091 个有中文名」，缺口就是这两条。
-- 只写 zhCN 槽，绝不碰 enUS（服务端与机器人都用 enUS 取名施法）。
-- By leewheel 20261203

UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '墨汁喷射'
WHERE `ID` = 355807;

UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '扭曲倒影'
WHERE `ID` = 2119208;

-- End By leewheel
