-- By leewheel 20261210
-- Harrison Jones「冒险模式商人」(179541) 汉化补丁。
--
-- 【来源】上游 2026-12-10 提交 9c90c6001a「feat(DB/CoA): add Harrison Jones, the Adventurer's Coin vendor (#15416)」
--   把 179541 补进 creature_template / npc_text / gossip_menu / creature / npc_vendor / conditions，
--   但**只有英文**。按本单位铁律，玩家可见文本必须补中文：
--   NPC 名与称号、对话正文、菜单选项文本，三处全部补齐。
--
-- 【编号】上游英文迁移走 01-03，本地中文补丁按既定策略排在后面：本文件为 57
--   （50-53 是 12-09 那批的中文补丁，55 是启动报错修复，56 是索格林之伤伪装）。
--
-- 【幂等】三张 locale 表全部「先 DELETE 该键再 INSERT」，重复执行结果一致。
--
-- 【注意】本文件含中文，导入时必须带 --default-character-set=utf8mb4。
-- End By leewheel

SET NAMES utf8mb4;

-- ---------- 1. NPC 名与称号 ----------
-- 原英文 name = 'Harrison Jones'，subname = 'Adventurer Mode Vendor'
-- 人名按通用译法「哈里森·琼斯」；称号译「冒险模式商人」（Adventurer Mode 是本服的一个模式名，直译保留）
DELETE FROM `creature_template_locale` WHERE `entry` = 179541 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(179541, 'zhCN', '哈里森·琼斯', '冒险模式商人', 0);

-- ---------- 2. 对话正文 ----------
-- 原英文全文（text0_0 与 text0_1 内容相同，中文两列同样都给）：
--   "Well, well! Look who's here, ready for a shopping spree! A true hero always deserves a bit of style and
--    convenience, don't you think? Step right up, my friend, and feast your eyes on these magnificent treasures
--    from across Azeroth and beyond.    Remember, my friend, life's an adventure, and every hero deserves to
--    look and feel legendary. So, what'll it be? Step into the world of Harrison Jones-approved luxury and style,
--    and let the treasures of Azeroth become a testament to your greatness!"
DELETE FROM `npc_text_locale` WHERE `ID` = 179541 AND `Locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`, `Text0_1`) VALUES
(179541, 'zhCN',
 '哎呀呀，看看是谁来了，这是准备大肆采购一番啊！真正的英雄，总该配得上几分风采与便利，你说是不是？走上前来，我的朋友，好好欣赏这些来自艾泽拉斯乃至更远之处的稀世珍宝吧。  记住，我的朋友，人生本就是一场冒险，每位英雄都该看起来、也感觉像是个传奇。那么，你想要哪一样？走进哈里森·琼斯认可的奢华与格调，让艾泽拉斯的珍宝成为你伟大之处的见证吧！',
 '哎呀呀，看看是谁来了，这是准备大肆采购一番啊！真正的英雄，总该配得上几分风采与便利，你说是不是？走上前来，我的朋友，好好欣赏这些来自艾泽拉斯乃至更远之处的稀世珍宝吧。  记住，我的朋友，人生本就是一场冒险，每位英雄都该看起来、也感觉像是个传奇。那么，你想要哪一样？走进哈里森·琼斯认可的奢华与格调，让艾泽拉斯的珍宝成为你伟大之处的见证吧！');

-- ---------- 3. 菜单选项 ----------
-- 原英文 OptionText = 'I want to browse your goods.'（OptionBroadcastTextID 3370 未动，中文只覆盖显示文本）
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 179541 AND `OptionID` = 1 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`, `BoxText`) VALUES
(179541, 1, 'zhCN', '我想看看你卖的货。', NULL);

-- End By leewheel
