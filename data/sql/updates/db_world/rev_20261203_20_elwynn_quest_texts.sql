-- By leewheel 20261205
-- 修复：艾尔文森林几个任务的进度与交付文本为空，交任务时弹出空白窗口。
-- 涉及 254106「附魔矿物」(Kitta Firewind 11072)、254107「意外结果」与 254108「最后的挖掘」
-- (Agent Serina Vale 996114)、100071「迪菲亚暴动」(Melika Isenstrider 6778)、
-- 254041「向将军报告」(General Marcus Jonathan 466)。
-- 原始台词没有存档（任务缓存不保存），这批文本按任务描述新写。
--
-- 🔴 汉化规矩：英文原文写主表（enUS 基准），中文译文写 locale 表的 zhCN 行。
--    绝不把主表的英文替换成中文。
-- $N/$B 为客户端占位符，保持原样。
-- End By leewheel
DELETE FROM `quest_request_items` WHERE `ID` IN (254106, 254107, 254108, 100071);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(254106, 0, 0, 'A fragment from the Jasperlode Mine? Theocritus mentioned something of the sort. Do you have it with you, $N?', 0),
(254107, 0, 0, 'Did you test the fragment, $N? I need to know what that mineral can do before the Defias find out.', 0),
(254108, 0, 0, 'Have you spoken with the people working at the Lion''s Pride Inn yet? Someone in there has been feeding the Defias, and I want to know who.', 0),
(100071, 0, 0, 'Oh, you''re back. Did you... go out to that camp east of here? The Bandit Bastion, I think they call it.', 0);

DELETE FROM `quest_request_items_locale` WHERE `ID` IN (254106, 254107, 254108, 100071) AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`, `VerifiedBuild`) VALUES
(254106, 'zhCN', '碧玉矿洞的碎片？西奥克里斯提斯提到过类似的东西。你带在身上了吗，$N？', 0),
(254107, 'zhCN', '你测试过那块碎片了吗，$N？我必须在迪菲亚发现之前弄清那矿物的用处。', 0),
(254108, 'zhCN', '你问过狮王骄傲旅店里干活的人了吗？那里有人一直在给迪菲亚通风报信，我要知道是谁。', 0),
(100071, 'zhCN', '哦，你回来了。你……去过东边那个营地了吗？我记得他们管它叫强盗堡垒。', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (254106, 254107, 254108, 100071, 254041);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(254106, 0, 0, 0, 0, 0, 0, 0, 0, 'So this is what the Defias are digging for. It looks ordinary enough... and yet I can already feel something stirring in it.$B$BA small enchantment should tell us how it reacts to magic. Stand back a little, $N.', 0),
(254107, 0, 0, 0, 0, 0, 0, 0, 0, 'That unstable, from a single fragment? Then the Defias are not mining this for coin.$B$BIf they learn to harness it, no one in Elwynn will be safe. Good work, $N. We are one step ahead of them, for now.', 0),
(254108, 0, 0, 0, 0, 0, 0, 0, 0, 'So that is our mole. The charred documents were right after all.$B$BI will see to it that this one answers for every word passed to the Defias. You have done Goldshire a great service, $N.', 0),
(100071, 0, 0, 0, 0, 0, 0, 0, 0, 'You really went out there? I... thank you, $N.$B$BMaybe now travelers will feel safe on the roads again, and the taproom won''t be so quiet anymore.', 0),
(254041, 0, 0, 0, 0, 0, 0, 0, 0, 'A report for me? Let me see it.$B$B... This is troubling news, $N. The Defias grow bolder by the day. I will see that this reaches the right hands. You did well to bring it straight to Stormwind.', 0);

DELETE FROM `quest_offer_reward_locale` WHERE `ID` IN (254106, 254107, 254108, 100071, 254041) AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(254106, 'zhCN', '原来迪菲亚挖的就是这个。它看起来平平无奇……可我已经能感觉到里面有东西在蠢蠢欲动。$B$B一个小法术就能看出它遇到魔法会有什么反应。你退后一点，$N。', 0),
(254107, 'zhCN', '这么不稳定，还只是一块碎片？看来迪菲亚挖它不是为了钱。$B$B如果他们学会驾驭它，艾尔文就再没有安全的地方了。干得好，$N。眼下我们总算领先他们一步。', 0),
(254108, 'zhCN', '原来内鬼就是他。那些烧焦的文件果然没错。$B$B我会让他为每一句传给迪菲亚的话付出代价。你为闪金镇立了大功，$N。', 0),
(100071, 'zhCN', '你真的去了那里？我……谢谢你，$N。$B$B也许现在旅人们走在路上会安心些，酒馆也不会再这么冷清了。', 0),
(254041, 'zhCN', '给我的报告？让我看看。$B$B……这消息令人不安，$N。迪菲亚一天比一天胆大。我会让它送到该看的人手里。你直接把消息送到暴风城，做得很好。', 0);
