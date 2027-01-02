-- By leewheel 20270102
-- 汉化：上游合并带入的模型预览馆 gossip 菜单（zzzz_rev_20270101_02）与银行代券描述（zzzz_rev_20270101_03）
-- 并修正 item_template_locale 110002 的 zhCN 错位译文（原挂「血肉撕裂者的肉钩」）
-- 幂等：UPDATE 带 BINARY 原值守卫，REPLACE 按主键覆盖

-- 模型预览馆 gossip 菜单汉化
UPDATE `gossip_menu_option` SET `OptionText` = '28：新模型（退移植正式服坐骑）'
  WHERE `MenuID` = 9429001 AND `OptionID` = 28 AND BINARY `OptionText` = '28: New models (backported retail mounts)';

UPDATE `gossip_menu_option` SET `OptionText` = '至暗之夜（194 个模型）'
  WHERE `MenuID` = 9429010 AND `OptionID` = 0 AND BINARY `OptionText` = 'Midnight (194 models)';

UPDATE `gossip_menu_option` SET `OptionText` = '暗影国度（75 个模型）'
  WHERE `MenuID` = 9429010 AND `OptionID` = 1 AND BINARY `OptionText` = 'Shadowlands (75 models)';

UPDATE `gossip_menu_option` SET `OptionText` = '地心之战（165 个模型）'
  WHERE `MenuID` = 9429010 AND `OptionID` = 2 AND BINARY `OptionText` = 'The War Within (165 models)';

UPDATE `gossip_menu_option` SET `OptionText` = '返回'
  WHERE `MenuID` = 9429010 AND `OptionID` = 3 AND BINARY `OptionText` = 'Back';

-- 银行代券描述汉化（上游 zzzz_rev_20270101_03 改了基表英文描述，玩家可见 zhCN 槽同步补上）
REPLACE INTO `item_template_locale` (`ID`, `Locale`, `Name`, `Description`, `VerifiedBuild`) VALUES
(1180485, 'zhCN', '界域银行标签凭证', '需要把界域银行加入你的收藏。', NULL),
(110002, 'zhCN', '个人银行标签凭证', '需要把个人银行加入你的收藏。', NULL),
(134986, 'zhCN', '个人银行标签凭证', '需要把个人银行加入你的收藏。', NULL);

-- End By leewheel
