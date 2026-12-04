-- By leewheel 20261205
-- 修复：幻化收藏「星界权威」(106562) 下架 —— 清零三种货币价格、移出幻化集市缓存池，
-- 并把物品 8950001 的描述从「123 件可能物品」改为「122 件可能物品」。
-- 上游原脚本只改了 item_template.description（enUS），实测该字段不含这个串（等于空操作）；
-- 玩家看到的是 item_template_locale 的 zhCN 描述，这里同步改掉，避免中英文不一致。
-- End By leewheel
UPDATE `coa_client_vanity_collection`
SET `DonationPointCost` = 0, `SeasonalPointCost` = 0, `BazaarTokenCost` = 0
WHERE `ItemID` = 106562
  AND EXISTS (SELECT 1 FROM (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0) AS `g`);

DELETE FROM `ethereal_bazaar_cache_pool`
WHERE `cache_item` = 8950001 AND `reward_item` = 106562
  AND EXISTS (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0);

UPDATE `item_template`
SET `description` = REPLACE(`description`, 'One of 123 possible items', 'One of 122 possible items')
WHERE `entry` = 8950001
  AND NOT EXISTS (SELECT 1 FROM `ethereal_bazaar_cache_pool` WHERE `cache_item` = 8950001 AND `reward_item` = 106562);

-- By leewheel 20261205 玩家实际看到的中文描述同步（123 → 122）
UPDATE `item_template_locale`
SET `Description` = REPLACE(`Description`, '123 件可能物品', '122 件可能物品')
WHERE `ID` = 8950001 AND `locale` = 'zhCN';
-- End By leewheel
