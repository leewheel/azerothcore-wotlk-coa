-- By leewheel 20261227 神器补丁包：补齐神器之魂物件基础模板
-- 神器补丁包只带 12 月 19 日之后的增量 SQL，当前库没有初始模板 900001；
-- 这里按包内 AscArtifactObjectScript 的约定先建立 type=2 可交互物件，官方模型 9301 已在两端 DBC 中。
-- End By leewheel

INSERT INTO `gameobject_template`
  (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`,
   `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`,
   `Data10`, `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`,
   `Data19`, `Data20`, `Data21`, `Data22`, `Data23`, `AIName`, `ScriptName`, `VerifiedBuild`)
VALUES
  (900001, 2, 9301, '神器之魂', '', '', '', 1,
   0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', '', 12340)
ON DUPLICATE KEY UPDATE
  `type`       = VALUES(`type`),
  `displayId`  = VALUES(`displayId`),
  `name`       = VALUES(`name`),
  `size`       = VALUES(`size`),
  `ScriptName` = VALUES(`ScriptName`);

-- 补回力量谷剑体本体 guid=900001；包内 rev_20261219_01 只更新该行并新增底座 900002。
INSERT INTO `gameobject`
  (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`,
   `position_x`, `position_y`, `position_z`, `orientation`,
   `rotation0`, `rotation1`, `rotation2`, `rotation3`,
   `spawntimesecs`, `animprogress`, `state`, `ScriptName`, `VerifiedBuild`, `Comment`)
VALUES
  (900001, 900001, 1, 0, 0, 1, 1,
   1574.1307, -4433.251, 6.215407, -2.33874,
   0, 0, -0.9205046194683307, 0.39073167972083295,
   6000, 100, 1, '', 0, '神器之魂（奥格瑞玛力量谷）')
ON DUPLICATE KEY UPDATE
  `id`           = VALUES(`id`),
  `map`          = VALUES(`map`),
  `position_x`   = VALUES(`position_x`),
  `position_y`   = VALUES(`position_y`),
  `position_z`   = VALUES(`position_z`),
  `orientation`  = VALUES(`orientation`),
  `rotation0`    = VALUES(`rotation0`),
  `rotation1`    = VALUES(`rotation1`),
  `rotation2`    = VALUES(`rotation2`),
  `rotation3`    = VALUES(`rotation3`),
  `spawntimesecs`= VALUES(`spawntimesecs`),
  `animprogress` = VALUES(`animprogress`),
  `state`        = VALUES(`state`),
  `ScriptName`   = VALUES(`ScriptName`);
