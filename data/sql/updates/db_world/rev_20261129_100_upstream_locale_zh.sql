-- 上游 63 提交带来的玩家可见文本汉化
-- 范围：便携派对拼盘（物品/生物/对话/六个点心的变形技能）、不稳定的时光之镜、被遗忘的阿凡达 Kire'velai
-- 做法：主表英文原样保留，中文一律落 *_locale 表；变形技能名与提示直接写 spell_dbc 的 zhCN 段，
--       并靠文件编号 100 保证在本批 06 号（写 spell_dbc 主表）之后执行。
-- By leewheel 2026年11月29日

-- 一、物品：便携派对拼盘 9707200
DELETE FROM `item_template_locale` WHERE `ID` = 9707200 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES
(9707200, 'zhCN', '便携派对拼盘', '摆出一桌点心，请自取一份，也留些给别人！', 0);

-- 二、生物：拼盘本体、时光之镜、Kire'velai
DELETE FROM `creature_template_locale` WHERE `entry` IN (11000400, 506015, 501008) AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(11000400, 'zhCN', '便携派对拼盘', '糕点分发者', 0),
(506015, 'zhCN', '不稳定的时光之镜', '', 0),
(501008, 'zhCN', '基雷维莱', '', 0);

-- 三、拼盘对话文本 9990600
DELETE FROM `npc_text_locale` WHERE `ID` = 9990600 AND `Locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`, `Text0_1`) VALUES
(9990600, 'zhCN', '各色可口点心就摆在你面前。请取一份，也留些给别人分享！',
    '各色可口点心就摆在你面前。请取一份，也留些给别人分享！');

-- 四、拼盘六个点心的变形技能名与提示（主表由 rev_20261129_06 写入）
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '便携派对拼盘',
    `Description_Lang_zhCN` = '', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` = 9978100;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '便携派对拼盘·点心',
    `Description_Lang_zhCN` = '', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` = 9978101;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '一块蛋糕',
    `Description_Lang_zhCN` = '正在享用一块蛋糕。', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` = 9978102;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '油脂玛芬',
    `Description_Lang_zhCN` = '好吃……？', `AuraDescription_Lang_zhCN` = '变成了海象人的样子。'
    WHERE `ID` = 9978103;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '岩石加冰',
    `Description_Lang_zhCN` = '', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` = 9978104;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '无糖烈酒雪葩',
    `Description_Lang_zhCN` = '体型增大。', `AuraDescription_Lang_zhCN` = '你的体型增大了。'
    WHERE `ID` = 9978105;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '派对必备',
    `Description_Lang_zhCN` = '准备开派对。', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` = 9978106;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '蛋筒雪',
    `Description_Lang_zhCN` = '好吃！', `AuraDescription_Lang_zhCN` = ''
    WHERE `ID` IN (9978107, 9978108, 9978109, 9978110);

-- End By leewheel
