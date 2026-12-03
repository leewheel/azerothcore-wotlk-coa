-- 2026-12-02 批次重写的 NPC 台词（creature_text）只有英文，NPC 说出口时中文客户端会显示英文。
-- 本脚本补 9 条 zhCN 台词：黑海岸玛塞斯特拉线、泰达希尔艾露娜圣餐线、多兰纳尔图书馆、洛克莫丹的伤兵。
-- 只写 creature_text_locale，不改 creature_text 的 enUS 主表。
-- 幂等：先删本批三元组的 zhCN 行再插入。
-- By leewheel 20261203

DELETE FROM `creature_text_locale` WHERE `Locale` = 'zhCN' AND
  (`CreatureID` = 3567   AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 161726 AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 161727 AND `GroupID` = 2 AND `ID` = 0) OR
  (`CreatureID` = 161728 AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 161782 AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 161782 AND `GroupID` = 0 AND `ID` = 1) OR
  (`CreatureID` = 162881 AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 254996 AND `GroupID` = 0 AND `ID` = 0) OR
  (`CreatureID` = 256301 AND `GroupID` = 0 AND `ID` = 0);

INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES
(3567, 0, 0, 'zhCN', '阿德里莉亚是我们最受敬重的将军之一。接近她时，要守规矩，也别小看她的哨兵。'),
(161726, 0, 0, 'zhCN', '又是尸体？'),
(161727, 2, 0, 'zhCN', '等血肉被祝圣之后，把它带到吉尔盖恩面前。由他来判断艾露娜的圣餐是否已备妥……还是仍需要再做些什么。'),
(161728, 0, 0, 'zhCN', '把祝圣过的血肉作为供品，放在巨兀鹰的巢里。届时艾露娜便会接纳你，与你完成圣餐的缔约。'),
(161782, 0, 0, 'zhCN', '你的血肉正好可以顶替我这一份！'),
(161782, 0, 1, 'zhCN', '我已经献出够多自己了！滚开，别碰我的遗骸，亵渎者！'),
(162881, 0, 0, 'zhCN', '我叫阿蕾娜·语枝，是多兰纳尔图书馆的学识守护者。你的好奇心会在我这里受到欢迎。尽管问，问到满意为止。'),
(254996, 0, 0, 'zhCN', '撑住，姐妹，再撑一会儿……'),
(256301, 0, 0, 'zhCN', '呃……');

-- End By leewheel
