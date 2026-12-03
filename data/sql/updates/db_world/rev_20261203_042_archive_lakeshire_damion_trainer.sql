-- 2026-12-03 归档：湖畔镇达米恩成为裁缝训练师 + 赤脊山任务文本修正 + 中文补译。
--
-- 来源：原 rev_20261201_10_coa_lakeshire_damion_trainer_old_mistakes.sql（一直留在 pending_db_world 未归档）。
-- 原文的英文任务文本按原文搬入；本次额外补上 zhCN 行（原文没有中文，玩家会看到英文）。
--
-- 一、达米恩·廷德尔（255201）在怪物缓存里是裁缝训练师，但 rev_20261010_98 没给他训练师数据。
--     他教标准裁缝列表（训练师 74）。他的招呼语未知，所以直接打开训练窗口（npcflag 80，同 Paxton Ganter 的做法）。
--
-- 二、任务「旧日的错误」（255112）交任务文本：任务只要求回去找伊德莉亚·所罗门夫人，没有进行中文本。
--
-- 三、rev_20261010_98 把这些赤脊山任务正文的段落分隔存成了四个空格，客户端会显示成一整段。
--     按原英文文本的断行位置替换成 $B$B。
--
-- 四、补齐赤脊山系列缺失的进行中文本与交任务文本。
--
-- By leewheel 20261203

-- 一、训练师
UPDATE `creature_template` SET `npcflag` = 80 WHERE `entry` = 255201;
DELETE FROM `creature_default_trainer` WHERE `CreatureId` = 255201;
INSERT INTO `creature_default_trainer` (`CreatureId`, `TrainerId`) VALUES
(255201, 74);

-- 二、旧日的错误（255112）交任务文本（英文）
DELETE FROM `quest_offer_reward` WHERE `ID` = 255112;
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`,
  `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(255112, 0, 0, 0, 0, 0, 0, 0, 0, 'Enchanting and spell tracking, but no direct reinforcement? Very well, it''s better than I would have gotten. I''ll let the guards on standby here know to make a trip to the tower as soon as they can.$B$B...I suppose I do owe you an explanation. I was an aspiring mage in my youth; a bit too aspiring, I suppose. I was eager to prove myself, and started delving into spells beyond my means. The first couple were reasonable enough, but eventually it caught up to me, and the rest of the tower around me.$B$BIt was honestly a miracle I survived. Of course, the backlash burned out my ability to use magic, not that I had any future left as an apprentice there regardless, so perhaps it''s just as well I couldn''t turn to some other path.$B$BIt all worked out in the end. I wouldn''t have met my husband otherwise, or have my grandkids.', 0);

-- 二之二、255112 中文交任务文本
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 255112 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES
(255112, 'zhCN', '附魔与法术追查，却没有直接的增援？也罢，总比我原本能等到的要好。我会通知驻守在此的卫兵，让他们尽快去一趟塔楼。$B$B……我想我确实欠你一个解释。我年轻时是个志向远大的法师，也许志向过大了些。我急着证明自己，开始钻研超出自己能力范围的法术。最初几个还算稳妥，但终于还是反噬了我，以及我周围整座塔楼。$B$B我能活下来，说实话是奇迹。反噬烧尽了我施法的能力——反正我在那儿做学徒本来也没什么前途了，所以也许断了别的路反而更好。$B$B最后一切都圆满收场。否则我不会遇见我的丈夫，也不会有这些孙辈。');

-- 三、段落分隔修正
UPDATE `quest_template` SET `QuestDescription` = REPLACE(`QuestDescription`, '    ', '$B$B')
WHERE `ID` IN (254067, 254068, 254069, 254070, 254071, 255111, 255112, 255113, 255114, 255116, 255117);

-- 四、进行中文本（英文）
DELETE FROM `quest_request_items` WHERE `ID` IN (254069, 255113, 255114, 255117);
INSERT INTO `quest_request_items` (`ID`, `EmoteOnComplete`, `EmoteOnIncomplete`, `CompletionText`, `VerifiedBuild`) VALUES
(254069, 0, 0, 'Have you found anything yet?', 0),
(255113, 0, 0, 'Gnolls are good hunters, that''s the only good thing I can say about them. Hopefully they have some fresh meat laying around.', 0),
(255114, 0, 0, 'The Chalice of Tyrenel has sat in this chapel for generations. We cannot allow it to be lost.', 0),
(255117, 0, 0, 'You best find a good amount, who knows how many more I''ll need before the attacks stop.', 0);

-- 四之二、进行中文本（中文）
DELETE FROM `quest_request_items_locale` WHERE `ID` IN (254069, 255113, 255114, 255117) AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES
(254069, 'zhCN', '你找到什么了吗？'),
(255113, 'zhCN', '豺狼人都是好猎手，关于它们我也只能说这一句好话。但愿它们那儿剩了些新鲜肉。'),
(255114, 'zhCN', '泰瑞内尔圣杯在这礼拜堂里放了好几代人了。我们不能让它就此失落。'),
(255117, 'zhCN', '你最好多找一些，袭击停下来之前谁知道我还要用多少。');

-- 五、交任务文本（英文）
DELETE FROM `quest_offer_reward` WHERE `ID` IN (255113, 255114, 255116, 255117);
INSERT INTO `quest_offer_reward` (`ID`, `Emote1`, `Emote2`, `Emote3`, `Emote4`, `EmoteDelay1`, `EmoteDelay2`,
  `EmoteDelay3`, `EmoteDelay4`, `RewardText`, `VerifiedBuild`) VALUES
(255113, 0, 0, 0, 0, 0, 0, 0, 0, 'That''s what the gnolls...eat?$B$BLet''s see, this is...tarantula, I''m pretty sure. Lovely.$B$BI see some boar in here at least. Maybe I can figure out a way to make the rest of this palatable for us humans. It''s better than starving, so thanks.', 0),
(255114, 0, 0, 0, 0, 0, 0, 0, 0, 'It is still intact! You are truly blessed by the Light!$B$BI shall ensure it is safe here from now on. It should never have been stolen, but I...ah, that is not important.$B$BIn the Light''s name, I thank you, good traveler.', 0),
(255116, 0, 0, 0, 0, 0, 0, 0, 0, 'It''s nice to hear some good news for once.$B$BAlther''s Mill won''t be an easy position to hold, being close to Stonewatch and all, but I''m sure my husband would rather not stay entirely on the defensive.', 0),
(255117, 0, 0, 0, 0, 0, 0, 0, 0, 'Not bad. These are good planks, you have a fine eye.$B$BMaybe they really will manage to take the mill back, but this should be enough for now at least.', 0);

-- 五之二、交任务文本（中文）
DELETE FROM `quest_offer_reward_locale` WHERE `ID` IN (255113, 255114, 255116, 255117) AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES
(255113, 'zhCN', '豺狼人……就吃这些？$B$B让我看看，这是……塔兰图拉毒蛛，我确定。真好啊。$B$B至少这里还有点野猪肉。也许我能想办法把剩下的做得让咱们人类咽得下去。总比饿死强，多谢了。'),
(255114, 'zhCN', '它还完好无损！你真是蒙圣光庇佑！$B$B我会确保它从此在这里安然无恙。它本就不该被盗，可我当时……啊，那不重要了。$B$B以圣光之名，感谢你，善良的旅人。'),
(255116, 'zhCN', '偶尔听到点好消息真让人高兴。$B$B阿尔瑟磨坊离石望要塞那么近，这位置可不好守，但我相信我的丈夫不会甘心一直被动防守。'),
(255117, 'zhCN', '不错。这些木板是好料，你眼力不错。$B$B也许他们真能把磨坊夺回来，不过至少眼下的量够了。');

-- End By leewheel
