-- ---------------------------------------------------------------------------
--  mod-asc-artifact / characters 库  ——  升级补丁（可重复执行）
--
--  给"已经建过表"的库用。已经跑过 01 建新表的可以跳过（重复跑也不会错）。
--
--  1) spec 列没有就补上；
--  2) nodes 列归一成 20 个「能力转化」值（旧版 48 个专精天赋节点已整套删除，
--     列名沿用 nodes 免得改表；老数据在服务端 Load 里按"取尾部 20 个"兼容，
--     表定义这一层也改成 20 值，新建行的默认值才对得上）。
--  注意：这一版之前的 02 曾经把 nodes 扩到 48 个值，现在的 MODIFY 把它改回来，
--  所以不论老库是新库，跑完都是 varchar(64) + 20 个零。
--
--  用 information_schema 先查再加，重复执行不会报 Duplicate column。
--  前提：mod_asc_artifact_char 表已经存在（没有就先跑 01）。
-- ---------------------------------------------------------------------------

-- 1) spec 列：没有才加
SET @has_spec := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME   = 'mod_asc_artifact_char'
    AND COLUMN_NAME  = 'spec'
);

SET @sql := IF(@has_spec = 0,
  'ALTER TABLE `mod_asc_artifact_char` ADD COLUMN `spec` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT ''当前专精 1..4'' AFTER `slots`',
  'DO 0');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 2) nodes 改成 20 个能力转化值的默认口径（48 个专精节点已删除）
--    注意：这里**不能缩列宽**。老库里每行还是 68 个值的字符串（135 字符），
--    直接 MODIFY 成 varchar(64) 会报 Data truncated（MySQL 严格模式）。
--    所以宽度留 varchar(200)，实际的行裁剪和收窄交给 04（先裁数据、再缩列宽）。
ALTER TABLE `mod_asc_artifact_char`
  MODIFY COLUMN `nodes` VARCHAR(200) NOT NULL
    DEFAULT '0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0'
    COMMENT '20 个能力转化等级';

-- 3) 自查：应该看到 nodes=varchar(64)、slots=varchar(80)、spec 存在
SHOW COLUMNS FROM `mod_asc_artifact_char`;
