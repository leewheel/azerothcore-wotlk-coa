-- By leewheel 20261202
-- 译名统一：Xoroth 一律译「克索诺斯」，此前有一处写成了「克索罗」
--
-- 依据：英文原文是 Oath of Xoroth（任务 9302117），Xoroth 在官方中文里是「克索诺斯」。
-- 资料站（COA 数据信息）那边 150 多处也全是「克索诺斯」，我方只有这一条任务文本漏了「诺」字，
-- 于是同一个地名在游戏里出现两种写法 —— 玩家看任务会以为这是两个地方。
--
-- 连带改动：职业 17「Knight of Xoroth」的客户端显示名也从「克索罗斯骑士」改成「克索诺斯骑士」，
-- 走 DBC（ChrClasses.dbc）不走 SQL，与这条一起发。
--
-- 用 REPLACE 而不是重写整段，是因为这条任务的正文与目标里各出现一次「克索罗」，
-- 逐字替换能保证除了这个地名以外一个标点都不动。
-- 连带查出同一批的 9302217《暗影之誓》正文里也写了「盖着克索罗印记」，一并改掉，
-- 否则同一个地名在一前一后两个任务里还是两种写法。
UPDATE `quest_template_locale`
SET `Title`      = REPLACE(`Title`,      '克索罗', '克索诺斯'),
    `Details`    = REPLACE(`Details`,    '克索罗', '克索诺斯'),
    `Objectives` = REPLACE(`Objectives`, '克索罗', '克索诺斯')
WHERE `ID` = 9302117 AND `locale` = 'zhCN';

UPDATE `quest_template_locale`
SET `Title`      = REPLACE(`Title`,      '克索罗', '克索诺斯'),
    `Details`    = REPLACE(`Details`,    '克索罗', '克索诺斯'),
    `Objectives` = REPLACE(`Objectives`, '克索罗', '克索诺斯')
WHERE `ID` = 9302217 AND `locale` = 'zhCN';

-- End By leewheel 20261202
