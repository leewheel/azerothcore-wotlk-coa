-- 艾尔文heart堡（Fort Airheart）任务线汉化：任务 255022-255024、相关生物名、护送对话。
-- 上游 rev_20261213_13868_coa_fort_airheart_restore.sql 只提供英文原文，
-- 按规则不改上游 SQL 原文，中文另建本文件（locale/zhCN）。
-- By leewheel 2026年12月14日

-- ==================== 生物名 zhCN ====================
DELETE FROM `creature_template_locale` WHERE `entry` IN (255230,255231,255232,255233,255283,255296,255297) AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(255230, 'zhCN', '塞拉里奥士兵', NULL, 0),
(255231, 'zhCN', '塞拉里奥医者', NULL, 0),
(255232, 'zhCN', '迪特·霍尔斯顿', '塞拉里奥铁匠', 0),
(255233, 'zhCN', '法兰船长', NULL, 0),
(255283, 'zhCN', '维克托林·纽伯里', NULL, 0),
(255296, 'zhCN', '索斯莱努·铁牙', NULL, 0),
(255297, 'zhCN', '豪西斯·铁牙', NULL, 0);

-- ==================== 任务文本 zhCN ====================
DELETE FROM `quest_template_locale` WHERE `ID` IN (255022,255023,255024) AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale`
    (`ID`, `locale`, `Title`, `Details`, `Objectives`, `EndText`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`,
     `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`) VALUES
(255022, 'zhCN', '血债血偿',
 '在艾尔文堡击杀塞拉里奥海军陆战队员和塞拉里奥医者。',
 '山上那座人类的堡垒离我们太近了，早就让人寝食难安。酋长萨尔命令我们不要去招惹他们，我们也确实照做了 —— 因为他们同样没有来找我们的麻烦。$B$B可就在昨天，我的女儿被人类的刀剑砍倒。她虽然还活着，但全靠她自己的意志力撑着。她不是战士，她只是去给我们采集晚餐的食物。$B$B只要他们还在寻求杀戮，我们酋长想要的和平就不可能实现。我相信他也会明白这一点。',
 '', '返回贫瘠之地陶拉祖营地的索斯莱努·铁牙。',
 NULL, NULL, NULL, NULL, 0),
(255023, 'zhCN', '戴林的角色',
 '在艾尔文堡击杀法兰船长。',
 '你……拜托，听我说……$B$B他们把我丢下等死的时候……他们说法兰船长……命令他们动手……$B$B……想要开战……和陶拉祖开战……$B$B<这名牛头人似乎因为伤势而说话困难，但听起来你应该去干掉这个法兰船长。>',
 '', '返回贫瘠之地陶拉祖营地的豪西斯·铁牙。',
 NULL, NULL, NULL, NULL, 0),
(255024, 'zhCN', '叛徒中的叛徒',
 '护送维克托林·纽伯里离开艾尔文堡',
 '等等！$B$B<这个人类出人意料地说着一口流利的兽人语。>$B$B在杀我之前，至少听我说完 —— 我不是你们的敌人。我们本不该是敌人，与部落开战是普罗德摩尔女士最不愿看到的事。我们的命令是维持和平，但我们的船长原本是戴林麾下的人，看来他到现在还是更忠于他的老海军上将，而不是普罗德摩尔女士……$B$B倒也不能全怪他，我是唯一一个出面反对他的人，所以就被当成了叛徒。我知道你没有理由相信我，但我想离开这里，好把这一切都报告给普罗德摩尔女士。她想和你们的人民和平相处，至少我相信她的理想……看来只剩下我一个人相信了。',
 '帮助维克托林·纽伯里逃出艾尔文堡', '在贫瘠之地与维克托林·纽伯里交谈。',
 NULL, NULL, NULL, NULL, 0);

-- ==================== 任务完成文本 zhCN ====================
DELETE FROM `quest_offer_reward_locale` WHERE `ID` IN (255022,255023,255024) AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`) VALUES
(255022, 'zhCN', '那么此事了结了。我女儿的血没有得到偿还，而那些人类下次再从山上下来时，可得三思了。$B$B拿着这个，带着铁牙一族的谢意。', 0),
(255023, 'zhCN', '法兰……死了？那酋长想要的和平或许还能再维持一阵子。$B$B谢谢你，$N。休息吧 —— 我来守着。', 0),
(255024, 'zhCN', '我们总算逃出来了。我不会忘记这一切的，$N。$B$B普罗德摩尔女士会听到关于艾尔文堡的真相 —— 还有关于她那位船长的真相。', 0);

-- ==================== 护送对话 zhCN ====================
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 255283 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES
(255283, 0, 0, 'zhCN', '谢谢你。跟紧我 —— 要是法兰的人看见我从这里走出去，他们绝不会犹豫。'),
(255283, 1, 0, 'zhCN', '到这里就行了。我会前往塞拉摩，把一切都告诉普罗德摩尔女士。');

-- End By leewheel 2026年12月14日
