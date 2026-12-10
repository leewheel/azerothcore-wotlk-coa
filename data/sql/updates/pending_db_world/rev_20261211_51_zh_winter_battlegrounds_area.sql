-- By leewheel 20261211 汉化：冬 season 阿拉希盆地区域名
--  上游 rev_20261208_01_winter_battlegrounds.sql 新增 areatable_dbc ID=8508，
--  AreaName_Lang_enUS='Arathi Basin' 其余语言列全为空（含 zhCN），客户端会回落到英文。
--  这里只补中文列，不动上游写入的其它字段。
--  幂等：按主键 UPDATE，重复执行结果一致；必须在上述上游 SQL 之后执行。
UPDATE `areatable_dbc` SET `AreaName_Lang_zhCN` = '阿拉希盆地' WHERE `ID` = 8508;
-- End By leewheel
