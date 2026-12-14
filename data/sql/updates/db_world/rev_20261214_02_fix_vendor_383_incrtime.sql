-- 修复鱼贩 Jason Mathers（entry 383）出售的限量商品 incrtime=0，
-- 服务端启动报 "Table npc_vendor has maxcount but incrtime=0, ignore"，商品实际不刷新。
-- 参照其他渔商（1678/1684/2383）：强力鱼竿 9000 秒、水下诱鱼器 43200 秒。
-- By leewheel 2026年12月14日

UPDATE `npc_vendor` SET `incrtime` = 9000 WHERE `entry` = 383 AND `item` = 6365 AND `incrtime` = 0;
UPDATE `npc_vendor` SET `incrtime` = 43200 WHERE `entry` = 383 AND `item` = 6533 AND `incrtime` = 0;

-- End By leewheel 2026年12月14日
