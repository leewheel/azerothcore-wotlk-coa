-- 修复：巨魔女性模型 15841（Anjali 161734 只用这个模型）
-- 原版 creature_model_info 把 15840 / 15841 互相设成对方的异性模型，
-- 导致她有一半时间刷出来是男性巨魔。清掉这个互相映射。
--
-- By leewheel 20261204

UPDATE `creature_model_info` SET `DisplayID_Other_Gender` = 0 WHERE `DisplayID` IN (15840, 15841);

-- End By leewheel
