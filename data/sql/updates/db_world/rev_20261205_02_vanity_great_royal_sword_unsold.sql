-- By leewheel 20261206
-- 幻化收藏：把「伟大皇家之剑」从出售列表下架（源自上游 12-05 修复，重复执行结果不变）。
UPDATE `coa_client_vanity_collection`
SET `DonationPointCost` = 0, `SeasonalPointCost` = 0, `BazaarTokenCost` = 0
WHERE `ItemID` = 147863
  AND EXISTS (SELECT 1 FROM (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0) AS `g`);

DELETE FROM `ethereal_bazaar_pool`
WHERE `item` = 147863
  AND EXISTS (SELECT 1 FROM `coa_client_vanity_collection` WHERE `BazaarTokenCost` > 0);
-- End By leewheel
