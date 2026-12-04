-- By leewheel 20261205
-- 修复：Engrym（164472）的三个任务「地狱中的朋友」(175186)、「灰影」(175187)、
-- 「残忍的凯瑟里克」(175188) 的任务进度与交付窗口全空（#13780 #13782）。
-- 原文来自 AscensionES 翻译插件（HideXs/AscensionES a85da82fab, 2026-08-19,
-- data/Quests.lua 的 pEN/cEN 字段），与苍白荒地其它任务同源 rev_20261108_9969。
--
-- 🔴 汉化规矩：英文原文写主表（enUS 基准），中文译文写 locale 表的 zhCN 行。
--    绝不把主表的英文替换成中文。
-- $N/$B 为客户端占位符，保持原样。
-- End By leewheel
DELETE FROM `quest_request_items` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(175186, 0, 0, '<The dwarf''s ember-like eyes cast a frightened glance in your direction.>', 0),
(175187, 0, 0, 'Are they dead?', 0),
(175188, 0, 0, 'Do you have the ring?', 0);

DELETE FROM `quest_request_items_locale` WHERE `ID` IN (175186, 175187, 175188) AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`, `VerifiedBuild`) VALUES
(175186, 'zhCN', '<那个矮人火红的眼睛惊慌地朝你看了一眼。>', 0),
(175187, 'zhCN', '他们死了吗？', 0),
(175188, 'zhCN', '戒指带回来了吗？', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(175186, 0, 0, 0, 0, 0, 0, 0, 0, 'You aren''t... <Engrym''s ember-like eyes fix you with a feverish, paranoid gaze.>$B$BYou aren''t one of the Guild.$B$BMountaineer Captain Farignar sent you, then.$B$BThings have gotten complicated around here.', 0),
(175187, 0, 0, 0, 0, 0, 0, 0, 0, 'Individually, the Ashenshade yetis are formidable foes. But when they fight as a pack, they are nigh unbeatable.$B$BThere is more merit than you realize in having ventured into their den and made it out with your life.', 0),
(175188, 0, 0, 0, 0, 0, 0, 0, 0, 'So, you killed him.$B$B<Engrym''s gaze flares up like embers being stirred in a bonfire.>$B$BAnd you have his ring. Good!', 0);

DELETE FROM `quest_offer_reward_locale` WHERE `ID` IN (175186, 175187, 175188) AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(175186, 'zhCN', '你不是……<恩格里姆火红的眼睛用狂热而多疑的目光死死盯着你。>$B$B你不是公会的成员。$B$B那么是登山队队长法里格纳派你来的。$B$B这附近的事情变得复杂起来了。', 0),
(175187, 'zhCN', '单个来看，灰影雪怪是可怕的敌人。可一旦它们成群作战，几乎无人能敌。$B$B你能闯进它们的巢穴还活着出来，功劳比你以为的大得多。', 0),
(175188, 'zhCN', '这么说，你杀了他。$B$B<恩格里姆的目光像篝火中被拨动的余烬一样亮了起来。>$B$B你还带回了他的戒指。很好！', 0);
