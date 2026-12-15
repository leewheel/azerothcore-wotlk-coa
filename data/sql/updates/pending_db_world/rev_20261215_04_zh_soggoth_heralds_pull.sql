-- 索苟斯（Soggoth）召唤仪式三名传令官与 Boss 的喊话汉化（creature_text）
-- 上游 rev_20261212_00_coa_soggoth_heralds_pull.sql 新增 8 条台词（BroadcastTextId=0，客户端直接显示 Text 原文），
-- 按规则不改上游 SQL 原文，中文另写 creature_text_locale（locale=zhCN）。
-- 幂等：先删 zhCN 再插入。
-- By leewheel 2026年12月15日

DELETE FROM `creature_text_locale` WHERE `CreatureID` IN (64605, 64606, 64607, 64608) AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES
(64606, 0, 0, 'zhCN', '主人的意志不容违抗！'),
(64606, 1, 0, 'zhCN', '醒来吧，深渊之主！醒来痛饮吧！'),
(64607, 0, 0, 'zhCN', '你的鲜血将唤醒他！'),
(64607, 1, 0, 'zhCN', '醒来吧，深渊之主！醒来痛饮吧！'),
(64608, 0, 0, 'zhCN', '在尼奥罗萨的阴影中燃烧吧！'),
(64608, 1, 0, 'zhCN', '醒来吧，深渊之主！醒来痛饮吧！'),
(64605, 0, 0, 'zhCN', '是谁把我从梦中惊醒？那你就再也别想做梦了。');

-- End By leewheel
