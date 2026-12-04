-- 2026-12-03 前置：确保 coa_client_spell_description 具备中文两列，并建好 coa_client_spell_name。
--
-- 【为什么必须有这个文件】
--   本批 030 起的脚本都用到了 `DescriptionChs` / `ToolTipChs`，而老玩家的库里这张表
--   只有 ID / Description / ToolTip 三列。若没有本文件先加列，030 的 INSERT 会直接报
--   「ERROR 1054 Unknown column 'DescriptionChs' in 'field list'」并中止整次更新
--   （2026-12-03 实弹：导入到 50/73 时中断）。
--
--   所以本文件编号放在 020，确保排在所有用到这两列的脚本之前。
--
-- 【做法】用 information_schema 判断后条件式 ALTER，库里有这两列时什么也不做，可重复执行。
--   只加列，不删任何东西。
--
-- By leewheel 20261203

-- 一、给说明表加中文两列（已存在则跳过）
SET @has_desc_chs = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'coa_client_spell_description'
    AND COLUMN_NAME = 'DescriptionChs');
SET @add_desc_chs = IF(@has_desc_chs = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `DescriptionChs` TEXT NULL COMMENT ''技能说明的简体中文，仅中文会话使用'' AFTER `ToolTip`',
  'DO 0');
PREPARE s1 FROM @add_desc_chs;
EXECUTE s1;
DEALLOCATE PREPARE s1;

SET @has_tip_chs = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'coa_client_spell_description'
    AND COLUMN_NAME = 'ToolTipChs');
SET @add_tip_chs = IF(@has_tip_chs = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `ToolTipChs` TEXT NULL COMMENT ''光环说明的简体中文，仅中文会话使用'' AFTER `DescriptionChs`',
  'DO 0');
PREPARE s2 FROM @add_tip_chs;
EXECUTE s2;
DEALLOCATE PREPARE s2;

-- 二、技能名表（与 Spell.dbc 第 136 / 153 列对应）
CREATE TABLE IF NOT EXISTS `coa_client_spell_name` (
  `ID`          INT UNSIGNED NOT NULL           COMMENT 'Spell.dbc 的 ID',
  `Locale`      VARCHAR(4)   NOT NULL           COMMENT '语言码：zhCN / zhTW / enUS …',
  `Name`        VARCHAR(255) NULL DEFAULT NULL  COMMENT '技能名，对应 DBC 第 136 列 Name',
  `NameSubtext` VARCHAR(255) NULL DEFAULT NULL  COMMENT '等级后缀/副标题，对应 DBC 第 153 列 NameSubtext',
  `UpdatedAt`   INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间（unix 秒）',
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能名与等级后缀的按语言覆盖表；缺失则回落 Spell.dbc';

-- End By leewheel
