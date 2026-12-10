-- By leewheel 20261210
-- 冬幕节两个 COA 任务的中文补全：200169《拯救冬幕节！》、500000《冬幕节危机：格鲁普斯！》
--
-- 【背景】本次核心更新把这两个任务补回世界库（原库缺失，玩家接不到）。任务主表写的是英文：
--   任务标题、任务描述、交付文本、生物名（霜爪 / 格鲁普斯）、怪物台词、目标点提示全是英文。
--   中文玩家接任务后会看到整段英文，必须补中文。
--
-- 【做法】只写 locale 表，绝不碰 enUS 主表（铁律）：
--   任务文本   -> quest_template_locale（Title / Details / Objectives / ObjectiveText1 / CompletedText）
--   交付文本   -> quest_offer_reward_locale
--   生物名     -> creature_template_locale
--   怪物台词   -> creature_text_locale
--
-- 【译文口径】
--   Frostclaw      霜爪      （巨型雪怪的爪，与原文 Frost + claw 对应）
--   Grumpus        格鲁普斯  （冬幕节绿皮怪，官方中文译名）
--   Winter's Veil  冬幕节    （官方译名）
--   Alterac Mountains 奥特兰克山脉（官方译名）
--   Christmas Reveler 冬幕节狂欢者
--   Riko           里科
--
-- 幂等：全部 DELETE 后 INSERT，重复执行结果一致。
-- End By leewheel

-- 一、任务 200169《拯救冬幕节！》
DELETE FROM `quest_template_locale` WHERE `ID` = 200169 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale`
(`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `VerifiedBuild`) VALUES
(200169, 'zhCN', '拯救冬幕节！',
 '奥特兰克山脉里有一只邪恶的雪怪，它把城里所有的冬幕节礼物全都偷走了！$B$B求求你，一定要把礼物拿回来。要是拿不回来……唉，你想想那些孩子吧！那可就太惨了！$B$B你把它干掉，我重重有赏。它叫霜爪，去奥特兰克山脉找到它，杀了它！',
 '在奥特兰克山脉击杀霜爪。',
 '回到主城的冬幕节狂欢者那里复命。',
 '霜爪已击杀', 0);

DELETE FROM `quest_offer_reward_locale` WHERE `Id` = 200169 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`Id`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(200169, 'zhCN', '霜爪已经死了，礼物全都安然无恙！城里的孩子们终于能过上冬幕节了，$N。这份谢礼你收下。', 0);

-- 二、任务 500000《冬幕节危机：格鲁普斯！》
DELETE FROM `quest_template_locale` WHERE `ID` = 500000 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale`
(`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `VerifiedBuild`) VALUES
(500000, 'zhCN', '冬幕节危机：格鲁普斯！',
 '祝你冬幕节快乐，$n！$B$B大多数人都在享受冬幕节的盛宴，可总有些人恨不得把它取消。显然，我们必须尽全力阻止他们毁掉冬幕节。$B$B格鲁普斯就躲在奥特兰克山脉的雪地里，等着下手的最好时机。它对冬幕节的恨意已经满溢，我们必须阻止它！',
 '前往奥特兰克山脉，击败格鲁普斯，拯救冬幕节！',
 '回到里科那里复命。',
 '格鲁普斯已击杀', 0);

DELETE FROM `quest_offer_reward_locale` WHERE `Id` = 500000 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`Id`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(500000, 'zhCN', '今年格鲁普斯别想毁掉任何人的冬幕节了！你办了一件大好事，$N。这份礼物你收下，城里的每个孩子都感谢你。', 0);

-- 三、两只任务怪的中文名
DELETE FROM `creature_template_locale` WHERE `entry` IN (500226, 499455) AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(500226, 'zhCN', '霜爪', '', 0),
(499455, 'zhCN', '格鲁普斯', '', 0);

-- End By leewheel
