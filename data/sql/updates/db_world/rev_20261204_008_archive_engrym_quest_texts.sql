-- By leewheel 20261204
-- 归档：rev_20261203_12_engrym_quest_texts_from_addon.sql（上游 11-08 批次）
-- 修复：Engrym（164472）的任务"地狱中的朋友"(175186)、"灰影"(175187)、"残忍的凯瑟里克"(175188)
--       任务窗口进度/交付文本为空。原文取自 AscensionES 插件，本档按项目 i18n 规则汉化为简体中文。
-- 说明：原表无表情（0），保持；$B$B 为换行符、$N 为玩家名，属客户端占位符原样保留。
DELETE FROM `quest_request_items` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(175186, 0, 0, '那个矮人如炭火般发亮的眼睛惊恐地朝你瞥了一眼。', 0),
(175187, 0, 0, '他们死了吗？', 0),
(175188, 0, 0, '你带戒指来了吗？', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (175186, 175187, 175188);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(175186, 0, 0, 0, 0, 0, 0, 0, 0, '你不是……<$B$B<Engrym 如炭火般的眼睛用狂热而多疑的目光死死盯着你。>$B$B你不是公会的人。$B$B那么，是登山队队长法里纳尔派你来的？$B$B这附近的事情已经变得复杂起来了。', 0),
(175187, 0, 0, 0, 0, 0, 0, 0, 0, '单个来看，灰影雪人已经是难缠的对手。但要是它们成群结队地战斗，几乎无人能敌。$B$B你能闯进它们的巢穴又活着出来，这比你意识到的更值得称赞。', 0),
(175188, 0, 0, 0, 0, 0, 0, 0, 0, '这么说，你把他杀了。$B$B<Engrym 的目光像被拨动的篝火一样亮了起来。>$B$B你还带着他的戒指。很好！', 0);
-- End By leewheel 20261204
