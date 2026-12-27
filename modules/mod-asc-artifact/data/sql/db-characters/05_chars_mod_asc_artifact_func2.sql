-- ---------------------------------------------------------------------------
--  mod-asc-artifact / characters 库  ——  升级补丁（可重复执行）
--
--  给"已经建过表"的库用：右侧两个功能位「宠物+1」「镜像分身」改成真正的加点项
--  （左键加点花 1 点解锁、右键退点回收），需要多一列 funcs 存两格状态。
--
--  funcs : VARCHAR(8)，两个 0/1 值，逗号分隔
--          第 1 个 = 宠物+1，第 2 个 = 镜像分身
--          老数据默认 '0,0'（原来"花过任意点就亮"的角色，需要重新点这两格）
--
--  用 information_schema 先查再加，重复执行不会报 Duplicate column。
--  只加列、不动任何已有数据（不会 truncate）。
-- ---------------------------------------------------------------------------

SET @has_funcs := (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME   = 'mod_asc_artifact_char'
    AND COLUMN_NAME  = 'funcs'
);

SET @sql := IF(@has_funcs = 0,
  'ALTER TABLE `mod_asc_artifact_char` ADD COLUMN `funcs` VARCHAR(8) NOT NULL DEFAULT ''0,0'' COMMENT ''2 个功能位：宠物+1 / 镜像分身'' AFTER `spec`',
  'DO 0');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 自查：应该看到 funcs = varchar(8)、默认 0,0
SHOW COLUMNS FROM `mod_asc_artifact_char`;
