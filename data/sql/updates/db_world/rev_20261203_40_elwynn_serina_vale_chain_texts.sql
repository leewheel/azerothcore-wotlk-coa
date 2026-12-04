-- By leewheel 20261205
-- 修复：艾尔文森林 塞莉娜·维尔（Serina Vale）矿物任务链的进度与交付文本为空，交任务时弹出空白窗口。
-- 涉及 254038「开始挖掘」(塞莉娜·维尔 996115)、254095「奥术洞察」与 254099「测试混合物」
-- (泰奥克里特斯 313)、254098「混合试剂」(黎明·布莱特斯塔 958)。
-- 原始台词没有存档（任务缓存不保存），这批文本按任务描述新写。
--
-- 🔴 汉化规矩：英文原文写主表（quest_request_items / quest_offer_reward，enUS 基准），
--    中文译文写 locale 表（quest_request_items_locale / quest_offer_reward_locale 的 zhCN 行）。
--    绝不把主表的英文替换成中文。
-- $N/$B 为客户端占位符，保持原样。
-- End By leewheel

DELETE FROM `quest_request_items` WHERE `ID` IN (254095, 254098);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(254095, 0, 0, 'Agent Vale sent you? Then you must have something for me. Let me see it, $N.', 0),
(254098, 0, 0, 'Theocritus sent you with samples? Careful how you carry them, $N. Some of what we mix in here does not forgive spills.', 0);

DELETE FROM `quest_request_items_locale` WHERE `ID` IN (254095, 254098) AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`, `VerifiedBuild`) VALUES
(254095, 'zhCN', '维尔派你来的？那你一定带了东西给我。让我看看，$N。', 0),
(254098, 'zhCN', '泰奥克里特斯让你带样品过来？拿的时候小心点，$N。我们在这儿配的东西，洒出来可不是闹着玩的。', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (254038, 254095, 254098, 254099);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(254038, 0, 0, 0, 0, 0, 0, 0, 0, 'Good, you came alone. Out here no one listens but the Defias, and they are busy digging.$B$BThey have been hauling something out of the Jasperlode Mine. Not gold, not copper. I need to know what it is, $N.', 0),
(254095, 0, 0, 0, 0, 0, 0, 0, 0, 'Curious. I have never seen a mineral quite like this, and I have seen a great many.$B$BIt hums faintly when I hold it near the wards. Before I say more, I want to see how it behaves when mixed with something living.', 0),
(254098, 0, 0, 0, 0, 0, 0, 0, 0, 'Spider legs and a filled vial... Theocritus does like his little experiments.$B$BThere, mixed and settled. It looks like plain water now. Someone will have to taste it, $N, and I am afraid that someone is standing in front of me.', 0),
(254099, 0, 0, 0, 0, 0, 0, 0, 0, 'Nothing at all? No fever, no visions?$B$BThen in small amounts the mineral is harmless. That is good news for you, $N, and strange news for us. The Defias are not risking their necks for something harmless.', 0);

DELETE FROM `quest_offer_reward_locale` WHERE `ID` IN (254038, 254095, 254098, 254099) AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(254038, 'zhCN', '很好，你一个人来的。这地方除了迪菲亚没别人，而他们正忙着挖东西。$B$B他们一直从碧玉矿洞里往外搬东西。不是金子，也不是铜。我得知道那是什么，$N。', 0),
(254095, 'zhCN', '有意思。我从没见过这种矿物，而我这辈子见过太多了。$B$B我把它靠近结界时，它会轻微地嗡鸣。在我多说之前，我要先看看它和活物混在一起会怎么样。', 0),
(254098, 'zhCN', '蜘蛛腿和一瓶满的药剂……泰奥克里特斯就爱搞他那些小实验。$B$B好了，搅匀静置。现在看着跟清水一样。总得有人尝一口，$N，而恐怕站在我面前的那个人就是你。', 0),
(254099, 'zhCN', '什么反应都没有？不发烧，也没有幻象？$B$B那说明少量使用这种矿物是无害的。对你来说是好消息，对我们来说可就奇怪了。迪菲亚不会为了一样无害的东西去冒生命危险。', 0);
