-- 2026.12.02 任务 255141《Stone for Southshore》文案纠正（英文原串 + 简体中文一起改）
--
-- 玩家反馈：任务要求 15 块天青石矿石，但"无法采集、拾取"。
-- 全流程核查结论（By leewheel 20261202）：
--   1. 任务机制本身是"采集物品"，不是"击杀"：
--      RequiredItemId1 = 355224，RequiredItemCount1 = 15，RequiredNpcOrGo1 = 0。
--      任务计数器在数据库中就没有任何击杀要求。
--   2. 但任务追踪文本（LogDescription）原文写的是
--      "Reclaim 15 chunks of Azurite Ore FROM HILLSBrad MINERS"，
--      明写"从矿工处取得"，把玩家直接指向击杀矿工。
--   3. 而任务详述（QuestDescription）原文写的是
--      "Go to the mine and see to it, personally, that the workers can return to their duties."
--      让玩家亲自去矿洞确认工人能复工 —— 与"杀矿工"完全矛盾。
--   4. 两条来源路径实测：
--      采集 —— 全部 11 张掉落表里，355224 没有任何矿脉配置，矿脉点不出来；
--      拾取 —— 唯一来源是矿工 2269 的 75% 掉落，而矿工是南海镇友方阵营（faction 123），
--              联盟玩家无法攻击，部落玩家在洞里又受 15 个 Hillsbrad Attacker 干扰。
--      => 玩家说的"无法采集"与"无法拾取"两条反馈同时成立。
--
-- 本文件只改文案，让任务追踪与实际可行的玩法（采集矿脉）一致。
-- 采集来源由 001_bug158_azurite_vein.sql 补齐。
--
-- ★ 中英文必须一起改（By leewheel 20261202 补）：
--   quest_template 存的是 enUS 原串，玩家实际看到的中文在 quest_template_locale；
--   只改前者会出现「英文说去采集、中文还说去杀矿工」的错配，中文玩家等于没修。
--   所以这条任务的完整文案（标题 / 详述 / 追踪目标 / 目标条目）统一放在本文件里，
--   004_zh_hillsbrad_quests_b.sql 不再重复处理 255141。

-- By leewheel 20261202

-- 一、英文原串（enUS）
-- 任务追踪说明：从"从矿工处取得"改为"去阿祖莱矿洞的矿脉采集"
UPDATE `quest_template`
SET `LogDescription` = 'Gather 15 chunks of Azurite Ore from the veins in the Azurelode Mine.'
WHERE `ID` = 255141;

-- 任务目标条目文本（客户端目标行显示的文字）
UPDATE `quest_template`
SET `ObjectiveText1` = 'Azurite Ore Gathered'
WHERE `ID` = 255141;

-- 二、简体中文（quest_template_locale.zhCN）
-- 先删后插，保证重复执行结果一致；Title / Details 一并写全，
-- 避免只覆盖追踪目标、标题却仍是旧值时出现中英不一致。
DELETE FROM `quest_template_locale` WHERE `ID` = 255141 AND `locale` = 'zhCN';

INSERT INTO `quest_template_locale`
(`ID`, `locale`, `Title`, `Details`, `Objectives`, `EndText`, `CompletedText`,
 `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`) VALUES
(255141, 'zhCN', '南海镇的石头',
 '二十……四十……六十——圣光在上，还是不够！\n\n你，那边的冒险者。\n\n如果你在找活干，我这儿正有一件事。我们已经抽调了一部分民兵去守住阿祖莱矿洞，可不管派多少守卫，矿工们还是吓得不敢开工。\n\n南海镇承受不起矿物短缺。\n\n去矿洞一趟，亲自把事情办妥，让工人们能回去干活。',
 '在阿祖莱矿洞的矿脉中采集 15 块天青石矿石。',
 NULL, NULL, '已采集天青石矿石', NULL, NULL, NULL, 0);

-- End By leewheel
