-- By leewheel 20261204
-- 修复：安吉丽（161734，#13813）只列出巨魔女性模型 15841，但原版 creature_model_info 把
-- 15840 与 15841 互相设为「另一性别」，导致她有一半时间以男性巨魔模型出现。
-- 清掉这两个模型的跨性别关联。
-- End By leewheel
UPDATE `creature_model_info` SET `DisplayID_Other_Gender` = 0 WHERE `DisplayID` IN (15840, 15841);
