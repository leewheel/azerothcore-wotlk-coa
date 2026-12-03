-- 2026-12-03 归档：女巫赫苏塔的石化凝视不再锁定目标。
--
-- 来源：原 rev_20261201_20_coa_hirsutta_gaze_untargeted.sql（一直留在 pending_db_world 未归档）。
-- 内容按原文搬入，未改动数值。
--
-- 背景：赫苏塔（161790）把石化凝视（256779）施放在受害者身上，于是施法完成后客户端仍把凝视对着那个人，
-- 即便对方已经绕到她身后。现在改为：当受害者在锥形范围内时，她对自己施放，朝向她面对的方向。
-- 凝视原本判定 24 度、15 码锥形，但它的施法特效扇面约 30 度、约 10 码。
-- 命中判定改为与特效一致：60 度锥形、10 码长。
--
-- By leewheel 20261203

DELETE FROM `spell_cone` WHERE `ID` = 256779;
INSERT INTO `spell_cone` (`ID`, `ConeDegrees`) VALUES
(256779, 60);

DELETE FROM `smart_scripts` WHERE `entryorguid` = 161790 AND `source_type` = 0 AND `id` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`,
  `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`,
  `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`,
  `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`,
  `target_y`, `target_z`, `target_o`, `comment`) VALUES
(161790, 0, 1, 0, 9, 0, 100, 0, 8000, 10000, 30000, 40000, 0, 10, 11, 256779, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, '女巫赫苏塔 - 战斗中受害者进入10码 - 施放「石化凝视」（自身朝向60度锥形，不锁定目标）');

-- End By leewheel
