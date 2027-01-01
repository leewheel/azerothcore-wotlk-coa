-- By leewheel 20270101
-- COA-013：商城套装存在无效奖励引用（玩家 DevKit v19 04-bazaar 幂等版）
-- 移除 7 条不存在物品的引用，补入 98868 与 649429 两件有效物品，可重复执行。
DELETE FROM `ethereal_bazaar_set_cache`
 WHERE (`cache_item`,`member_item`,`idx`,`count`) IN (
 (98869,98859,0,1),(98869,98861,2,1),(99003,49429,1,1),
 (210740,210743,2,1),(578923,578913,0,1),(578923,578915,2,1),(578923,578920,7,1)
 );
INSERT INTO `ethereal_bazaar_set_cache` (`cache_item`,`member_item`,`idx`,`count`)
 SELECT 98869,98868,8,1 FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM `ethereal_bazaar_set_cache` WHERE `cache_item`=98869 AND `member_item`=98868);
INSERT INTO `ethereal_bazaar_set_cache` (`cache_item`,`member_item`,`idx`,`count`)
 SELECT 99003,649429,1,1 FROM DUAL
 WHERE NOT EXISTS (SELECT 1 FROM `ethereal_bazaar_set_cache` WHERE `cache_item`=99003 AND `member_item`=649429);
-- End By leewheel
