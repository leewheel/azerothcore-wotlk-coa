-- 2026-12-19：新增第二套「神器之魂 + 底座」摆放点——暴风城贸易区（联盟侧）
-- 位置：map 0（东部王国）/ zoneId 1519（暴风城）/ areaId 10221（贸易区）
--       用户坐标 X=-8827.728 Y=644.4845 Z=94.72378
-- 结构与旧点（900001 剑体 / 900002 底座，map 1）完全一致：
--   · 剑体 guid 900003 → 模板 900001（displayId 1081375 FrostSoul.mdx、size 1、name 神器之魂、
--     ScriptName AscArtifactObjectScript → 右键打开神器面板）；Z = 底座 + 0.025（与旧点 6.190407/6.215407 同差）
--     朝向 orientation=-2.33874，四元数 (−0.920505, 0.390732)，与旧点剑体一致。
--   · 底座 guid 900004 → 模板 202236（displayId 9294 映像大厅官方祭坛模型）；
--     Z = 94.72378；朝向 orientation=-0.75986，四元数 (−0.370855, 0.928691)，与旧点底座一致。
--   两点均为 spawnMask=1、phaseMask=1、spawntimesecs=6000、animprogress=100、state=1。
-- 幂等：按主键 guid 插入或覆盖为下列值。
-- 生效：需重启 worldserver（启动时 ObjectMgr::LoadGameObjects 读取新 spawn）。
INSERT INTO gameobject
 (guid, id, map, zoneId, areaId, spawnMask, phaseMask,
  position_x, position_y, position_z, orientation,
  rotation0, rotation1, rotation2, rotation3,
  spawntimesecs, animprogress, state, ScriptName, VerifiedBuild, Comment)
VALUES
 (900003, 900001, 0, 1519, 10221, 1, 1,
  -8827.728, 644.4845, 94.74878, -2.33874,
  0, 0, -0.920505, 0.390732,
  6000, 100, 1, '', 0, '神器之魂（暴风城贸易区，与 900001 同模型/脚本）'),
 (900004, 202236, 0, 1519, 10221, 1, 1,
  -8827.728, 644.4845, 94.72378, -0.75986,
  0, 0, -0.370855, 0.928691,
  6000, 100, 1, '', 0, '神器之魂底座（暴风城贸易区，与 900002 同模型）')
ON DUPLICATE KEY UPDATE
 id            = VALUES(id),
 map           = VALUES(map),
 zoneId        = VALUES(zoneId),
 areaId        = VALUES(areaId),
 spawnMask     = VALUES(spawnMask),
 phaseMask     = VALUES(phaseMask),
 position_x    = VALUES(position_x),
 position_y    = VALUES(position_y),
 position_z    = VALUES(position_z),
 orientation   = VALUES(orientation),
 rotation0     = VALUES(rotation0),
 rotation1     = VALUES(rotation1),
 rotation2     = VALUES(rotation2),
 rotation3     = VALUES(rotation3),
 spawntimesecs = VALUES(spawntimesecs),
 animprogress  = VALUES(animprogress),
 state         = VALUES(state),
 ScriptName    = VALUES(ScriptName),
 VerifiedBuild = VALUES(VerifiedBuild),
 Comment       = VALUES(Comment);
