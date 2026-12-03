-- 2026-12-03 归档：审判地窖的绳子能把玩家送回上方。
-- 来源：原 rev_20261201_13_vaults_rope_back_up.sql（一直留在 pending_db_world 未归档）。
--
-- 背景：审判地窖（地图 936）暗烛画廊跳下点下方的梯子旁有根绳子，能把玩家送回上方。
-- 用绳子模板 2300696（Ascension 的绳子显示，原本没有刷点），坐标取自游戏内。
-- 使用时会施放 Ascension Rope 1（992706，跳到数据库坐标）。
--
-- By leewheel 20261203

UPDATE `gameobject_template` SET `AIName` = 'SmartGameObjectAI', `size` = 0.85 WHERE `entry` = 2300696;

DELETE FROM `gameobject` WHERE `guid` = 9360052;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(9360052, 2300696, 936, 0, 0, 7, 1, -6798.79, -5968.29, 153.1, 4.333, 0, 0, 0.827754, -0.561091, 0, 255, 1);

DELETE FROM `spell_target_position` WHERE `ID` = 992706 AND `EffectIndex` = 0;
INSERT INTO `spell_target_position` (`ID`, `EffectIndex`, `MapID`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`) VALUES
(992706, 0, 936, -6799.848, -5968.628, 165.105, 3.603);

DELETE FROM `smart_scripts` WHERE `entryorguid` = 2300696 AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(2300696, 1, 0, 0, 64, 0, 100, 0, 0, 0, 0, 0, 0, 0, 134, 992706, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, '绳子 - 使用时 - 施放「绳子 1」（跳回梯子顶部）');

-- End By leewheel
