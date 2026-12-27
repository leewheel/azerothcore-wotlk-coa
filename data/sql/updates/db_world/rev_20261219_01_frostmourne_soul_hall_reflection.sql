-- 2026-12-19 神器之魂：替换为 WLK 映像大厅副本（Halls of Reflection，map 668）官方霜之哀伤祭坛 + 霜之哀伤特效模型
--
-- 官方原件（保持不动，仅作为摆放参考）：
--   gameobject_template 202236  displayId 9294  name=Frostmourne Altar
--       -> WORLD\EXPANSION02\DOODADS\ICECROWN\ALTAR\ICECROWN_FROSTMOURNE_ALTAR.MDX（底座）
--   gameobject_template 202302  displayId 9301  name=Frostmourne
--       -> spells\icecrown_frostmourne_altar_effect.mdx（霜之哀伤 + 自带旋转气流特效）
--   官方摆放：guid 150229（祭坛，orient -0.75986）与 guid 150206（剑，orient -2.33874）同地重叠摆放；
--   两者在客户端 patch-2/patch-N 与 ZZO 的 GameObjectDisplayInfo.dbc 中已存在（9294 / 9301），贴图齐全，无需新增客户端文件。
--
-- 本脚本改动（幂等）：
--   1) 交互物件 900001（mod-asc-artifact 只接管该 entry 的 gossip）：
--      展示模型由旧自制幕帘 1081374 改为官方霜之哀伤特效模型 9301，size 0.05 -> 1，
--      位置改为用户指定坐标（力量谷 X=1574.1307 Y=-4433.251 Z=6.190407），剑整体比底座高 0.025；
--      朝向直接沿用映像大厅官方值（-2.33874），四元数与朝向一致。
--   2) 新增底座摆放记录 guid=900002，复用官方模板 202236（底座 displayId 9294，size 1），
--      坐标同用户指定点，朝向沿用官方值（-0.75986）。不改 202236 / 202302 模板本身。
--   3) 名称保持/补写为「神器之魂」，并补一条 zhCN 本地化名称。
--
-- 说明：旧自制模型 1081374 的 DBC 行与 ZZN 内 forge_curtain.m2/FC.BLP/FZERO.BLP 均原样保留，
--       回滚时把 gameobject_template 900001 改回 displayId=1081374,size=0.05，
--       gameobject 900001 恢复备份值（z=9.45432, orientation=5.75695 等），删除 guid=900002 即可。
-- 生效条件：需重启 worldserver 后物件模型/名称/位置才会下发客户端（客户端无需改动）。

-- 1) 交互物件模板：换成官方霜之哀伤特效模型，名称「神器之魂」
UPDATE gameobject_template
SET displayId = 9301,
    name      = '神器之魂',
    size      = 1
WHERE entry = 900001;

-- 2) 补 zhCN 本地化名称（原无 900001 记录）；
INSERT INTO gameobject_template_locale (entry, locale, name, castBarCaption, VerifiedBuild)
VALUES (900001, 'zhCN', '神器之魂', '', 12340)
ON DUPLICATE KEY UPDATE name = VALUES(name);

-- 3) 交互物件摆放：用户指定坐标 + 映像大厅官方剑朝向/旋转四元数（orient=-2.33874）
UPDATE gameobject
SET map         = 1,
    zoneId      = 0,
    areaId      = 0,
    spawnMask   = 1,
    phaseMask   = 1,
    position_x  = 1574.1307,
    position_y  = -4433.251,
    position_z  = 6.215407,
    orientation = -2.33874,
    rotation0   = 0,
    rotation1   = 0,
    rotation2   = -0.9205046194683307,
    rotation3   = 0.39073167972083295,
    spawntimesecs = 6000,
    animprogress  = 100,
    state         = 1,
    ScriptName    = ''
WHERE guid = 900001;

-- 4) 新增底座摆放记录（复用官方模板 202236，坐标同点，映像大厅官方祭坛朝向 -0.75986）
INSERT INTO gameobject
    (guid, id, map, zoneId, areaId, spawnMask, phaseMask,
     position_x, position_y, position_z, orientation,
     rotation0, rotation1, rotation2, rotation3,
     spawntimesecs, animprogress, state, ScriptName, VerifiedBuild, Comment)
VALUES
    (900002, 202236, 1, 0, 0, 1, 1,
     1574.1307, -4433.251, 6.190407, -0.75986,
     0, 0, -0.37085546197979025, 0.9286905977341197,
     6000, 100, 1, '', 0, '神器之魂底座（映像大厅官方祭坛模型）')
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
