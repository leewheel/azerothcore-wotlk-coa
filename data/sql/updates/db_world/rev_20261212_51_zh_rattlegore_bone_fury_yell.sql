-- 2026.12.12 上游血骨傀儡（Rattlegore）骨怒阶段喊话汉化（creature_text）
--
-- 上游 rev_20261210_69_scholomance_rattlegore_bone_fury.sql 新增一条 On Aggro 喊话，
-- BroadcastTextId 为 0，客户端直接显示 Text 原文，玩家在通灵学院下层会听到。
-- 本文件只覆盖这一条的中文文本，其余字段与上游完全一致，保证重跑幂等。
-- By leewheel 20261212

DELETE FROM `creature_text` WHERE `CreatureID` = 11622 AND `GroupID` = 0 AND `ID` = 0;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(11622, 0, 0, '你踏入了……痛苦的骨龛！', 14, 0, 100, 0, 0, 0, 0, 0, 'Rattlegore - On Aggro');

-- End By leewheel
