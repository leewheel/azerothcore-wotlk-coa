-- ---------------------------------------------------------------------------
--  mod-asc-artifact / characters 库
--
--  一个角色一行。class_id 只作参考记录，不参与主键：
--  飞升一个角色同时只有一个职业，换职业走 .asc reset。
--
--  ap      : 神器等级 1..82，直接等于可用总点数（转化 20 + 功能位 2 全点满后，词条还剩 60 点）
--  energy  : 距离下一级的能量进度
--  nodes   : 只存左栏 20 个「能力转化」等级（0..10，逗号分隔）。
--            列名沿用 nodes 是为了不改表；旧的 48 个专精天赋节点已整套删除
--  slots   : 24 条自选词条等级（0..5，逗号分隔，每条 5 级全解锁，词条总预算 70 点）
--  spec    : 当前专精 1..4，镜像分身按它挑轮换表
--  funcs   : 右侧两个功能位 0/1（1 = 宠物+1，2 = 镜像分身），各花 1 点，右键可退
-- ---------------------------------------------------------------------------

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
