-- By leewheel 20261204
-- 修复：艾尔文森林几个任务的进度与交付文本为空，交任务时弹出空白窗口。
-- 涉及 254106「附魔矿物」(Kitta Firewind 11072)、254107「意外结果」与 254108「最后的挖掘」
-- (Agent Serina Vale 996114)、100071「迪菲亚暴动」(Melika Isenstrider 6778)、
-- 254041「向将军报告」(General Marcus Jonathan 466)。
-- 原始台词没有存档（任务缓存不保存），这批文本按任务描述新写，并已汉化为简体中文。
-- End By leewheel
DELETE FROM `quest_request_items` WHERE `ID` IN (254106, 254107, 254108, 100071);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(254106, 0, 0, 'A fragment from the Jasperlode Mine? Theocritus mentioned something of the sort. Do you have it with you, $N?', 0),
(254107, 0, 0, 'Did you test the fragment, $N? I need to know what that mineral can do before the Defias find out.', 0),
(254108, 0, 0, 'Have you spoken with the people working at the Lion''s Pride Inn yet? Someone in there has been feeding the Defias, and I want to know who.', 0),
(100071, 0, 0, 'Oh, you''re back. Did you... go out to that camp east of here? The Bandit Bastion, I think they call it.', 0);

DELETE FROM `quest_offer_reward` WHERE `ID` IN (254106, 254107, 254108, 100071, 254041);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`, `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(254106, 0, 0, 0, 0, 0, 0, 0, 0, 'So this is what the Defias are digging for. It looks ordinary enough... and yet I can already feel something stirring in it.$B$BA small enchantment should tell us how it reacts to magic. Stand back a little, $N.', 0),
(254107, 0, 0, 0, 0, 0, 0, 0, 0, 'That unstable, from a single fragment? Then the Defias are not mining this for coin.$B$BIf they learn to harness it, no one in Elwynn will be safe. Good work, $N. We are one step ahead of them, for now.', 0),
(254108, 0, 0, 0, 0, 0, 0, 0, 0, 'So that is our mole. The charred documents were right after all.$B$BI will see to it that this one answers for every word passed to the Defias. You have done Goldshire a great service, $N.', 0),
(100071, 0, 0, 0, 0, 0, 0, 0, 0, 'You really went out there? I... thank you, $N.$B$BMaybe now travelers will feel safe on the roads again, and the taproom won''t be so quiet anymore.', 0),
(254041, 0, 0, 0, 0, 0, 0, 0, 0, 'A report for me? Let me see it.$B$B... This is troubling news, $N. The Defias grow bolder by the day. I will see that this reaches the right hands. You did well to bring it straight to Stormwind.', 0);
