-- 修正 12.14 艾尔文heart堡任务汉化的字段错位（255022/255023/255024）
-- rev_20261214_01_zh_fort_airheart.sql 把 quest_template_locale 的 Details 与 Objectives 两列写反：
--   核心 LoadQuestLocales / QuestDef 的对应关系是
--     Details    <- Quest::Details    （任务长说明 / QuestDescription）
--     Objectives <- Quest::Objectives （任务日志短句 / LogDescription）
--   写反后中文玩家看到任务长说明出现在「任务日志」区、短句出现在对话区。
-- 本文件只修正这两列，其余（Title/EndText/CompletedText/生物名/台词/交付文本）沿用原文件。
-- 幂等：直接 UPDATE；记录不存在时由原文件负责建立。
-- By leewheel 2026年12月15日

UPDATE `quest_template_locale` SET
  `Details` = '山上那座人类的堡垒离我们太近了，早就让人寝食难安。酋长萨尔命令我们不要去招惹他们，我们也确实照做了 —— 因为他们同样没有来找我们的麻烦。$B$B可就在昨天，我的女儿被人类的刀剑砍倒。她虽然还活着，但全靠她自己的意志力撑着。她不是战士，她只是去给我们采集晚餐的食物。$B$B只要他们还在寻求杀戮，我们酋长想要的和平就不可能实现。我相信他也会明白这一点。',
  `Objectives` = '在艾尔文堡击杀塞拉里奥海军陆战队员和塞拉里奥医者。'
WHERE `ID` = 255022 AND `locale` = 'zhCN';

UPDATE `quest_template_locale` SET
  `Details` = '你……拜托，听我说……$B$B他们把我丢下等死的时候……他们说法兰船长……命令他们动手……$B$B……想要开战……和陶拉祖开战……$B$B<这名牛头人似乎因为伤势而说话困难，但听起来你应该去干掉这个法兰船长。>',
  `Objectives` = '在艾尔文堡击杀法兰船长。'
WHERE `ID` = 255023 AND `locale` = 'zhCN';

UPDATE `quest_template_locale` SET
  `Details` = '等等！$B$B<这个人类出人意料地说着一口流利的兽人语。>$B$B在杀我之前，至少听我说完 —— 我不是你们的敌人。我们本不该是敌人，与部落开战是普罗德摩尔女士最不愿看到的事。我们的命令是维持和平，但我们的船长原本是戴林麾下的人，看来他到现在还是更忠于他的老海军上将，而不是普罗德摩尔女士……$B$B倒也不能全怪他，我是唯一一个出面反对他的人，所以就被当成了叛徒。我知道你没有理由相信我，但我想离开这里，好把这一切都报告给普罗德摩尔女士。她想和你们的人民和平相处，至少我相信她的理想……看来只剩下我一个人相信了。',
  `Objectives` = '护送维克托林·纽伯里离开艾尔文堡'
WHERE `ID` = 255024 AND `locale` = 'zhCN';

-- End By leewheel
