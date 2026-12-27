-- ---------------------------------------------------------------------------
--  mod-asc-artifact / characters 库  ——  按 (角色, 职业, 专精) 分档存神器进度
--
--  背景：原来 mod_asc_artifact_char 一个角色只存一行，所有职业/专精共用同一份进度，
--        导致在任意职业/专精的神器页上都能共享经验（能量）与加点。
--  方案：新增分档表 mod_asc_artifact_spec，主键 (guid, class_id, spec)；
--        服务端只读写“本角色当前职业 + 当前专精”这一行，击杀经验与加点都只落这一档。
--        旧表 mod_asc_artifact_char 保留不动（服务端仍把当前激活档镜像进去，
--        老存档首次登录自动迁入分档表）。
--  本脚本只新增表，不修改任何已有表/数据（幂等，可重复执行）。
-- ---------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS `mod_asc_artifact_spec` (
  `guid`       INT UNSIGNED     NOT NULL COMMENT '角色 guid',
  `class_id`   TINYINT UNSIGNED NOT NULL DEFAULT 0  COMMENT '职业 id（ChrClasses.dbc）',
  `spec`       TINYINT UNSIGNED NOT NULL DEFAULT 1  COMMENT '专精序号 1..4',
  `ap`         TINYINT UNSIGNED NOT NULL DEFAULT 1  COMMENT '该专精神器等级（= 总点数，上限 82）',
  `energy`     INT UNSIGNED     NOT NULL DEFAULT 0  COMMENT '下一级能量进度（经验）',
  `nodes`      VARCHAR(64)      NOT NULL DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0' COMMENT '20 个能力转化等级',
  `slots`      VARCHAR(80)      NOT NULL DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0' COMMENT '24 条自选词条等级',
  `funcs`      VARCHAR(8)       NOT NULL DEFAULT '0,0' COMMENT '2 个功能位：宠物+1 / 镜像分身',
  `updated_at` TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`guid`, `class_id`, `spec`),
  KEY `idx_guid_class_updated` (`guid`, `class_id`, `updated_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='飞升神器：按角色+职业+专精分档的进度/加点';
