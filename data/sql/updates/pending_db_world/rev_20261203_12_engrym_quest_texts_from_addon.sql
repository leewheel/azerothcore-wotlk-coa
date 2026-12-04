-- By leewheel 20261204
-- 修复：Engrym（164472）的三个任务「地狱中的朋友」(175186)、「灰影」(175187)、
-- 「残忍的凯瑟里克」(175188) 的任务进度与交付窗口全空（#13780 #13782）。
-- 原文来自 AscensionES 翻译插件（HideXs/AscensionES a85da82fab, 2026-08-19,
-- data/Quests.lua 的 pEN/cEN 字段），与苍白荒地其它任务同源 rev_20261108_9969。
-- 表情未知，保持 0；本档已按项目规则汉化为简体中文。
-- End By leewheel
DELETE FROM `quest_request_items` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(175186, 0, 0, '<The dwarf''s ember-like eyes cast a frightened glance in your direction.>', 0),
(175187, 0, 0, 'Are they dead?', 0),
(175188, 0, 0, 'Do you have the ring?', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(175186, 0, 0, 0, 0, 0, 0, 0, 0, 'You aren''t... <Engrym''s ember-like eyes fix you with a feverish, paranoid gaze.>$B$BYou aren''t one of the Guild.$B$BMountaineer Captain Farignar sent you, then.$B$BThings have gotten complicated around here.', 0),
(175187, 0, 0, 0, 0, 0, 0, 0, 0, 'Individually, the Ashenshade yetis are formidable foes. But when they fight as a pack, they are nigh unbeatable.$B$BThere is more merit than you realize in having ventured into their den and made it out with your life.', 0),
(175188, 0, 0, 0, 0, 0, 0, 0, 0, 'So, you killed him.$B$B<Engrym''s gaze flares up like embers being stirred in a bonfire.>$B$BAnd you have his ring. Good!', 0);
