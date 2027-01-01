-- By leewheel 20270101 bug_349 P2-2 补漏：9755 原文含真实换行，首次批量导出被 mysql -B 断行丢弃，此为补录
-- 9755 = Blood for Blood!（血债血偿），quest_template.LogTitle 为空，此处按经典官中译名补中文标题
-- 幂等：仅当无 zhCN 行时插入
USE `acore_world`;
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `VerifiedBuild`)
SELECT 9755, 'zhCN', '血债血偿', '我们的审讯一败涂地，$N。拷打——那当然不在考虑之列。我们需要的是一名潜入内部的德莱尼。$B$B我可以对你施放一道法术，让你看起来像个血精灵，还会调整你的语言。用这出瞒天过海之计，我们或许能从被俘的特工口中套出所需的情报。$B$B在这副伪装之下，我要你从囚犯们身上尽可能套取情报。$B$B还有，$N，伪装期间千万不要离开血色哨站，否则法术会失效。\\n', '与血色哨站的被俘日鹰特工谈谈，取回日鹰情报。完成后回去找主教阿德梅提乌斯。\\n', NULL, NULL, NULL, NULL, NULL, 0 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_template_locale` WHERE `ID`=9755 AND `locale`='zhCN');
-- End By leewheel
