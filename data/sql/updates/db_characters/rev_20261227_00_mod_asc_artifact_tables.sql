-- By leewheel 20261227 接入神器模块：角色库按职业/专精分档建表（新库可重复执行）
-- End By leewheel

CREATE TABLE IF NOT EXISTS `mod_asc_artifact_char` (
  `guid`       INT UNSIGNED     NOT NULL COMMENT '角色 guid',
  `class_id`   TINYINT UNSIGNED NOT NULL DEFAULT 0  COMMENT '记录用职业 id',
  `ap`         TINYINT UNSIGNED NOT NULL DEFAULT 1  COMMENT '神器等级（= 总点数，上限 82）',
  `energy`     INT UNSIGNED     NOT NULL DEFAULT 0  COMMENT '下一级能量进度',
  `nodes`      VARCHAR(64)      NOT NULL DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0' COMMENT '20 个能力转化等级',
  `slots`      VARCHAR(80)      NOT NULL DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0' COMMENT '24 条自选词条等级',
  `spec`       TINYINT UNSIGNED NOT NULL DEFAULT 1  COMMENT '当前专精 1..4',
  `funcs`      VARCHAR(8)       NOT NULL DEFAULT '0,0' COMMENT '2 个功能位：宠物+1 / 镜像分身',
  `updated_at` TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='飞升神器：能力转化、词条槽与功能位';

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
