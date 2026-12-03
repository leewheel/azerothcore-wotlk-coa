-- 2026-12-03 给 coa_client_spell_description 增加简体中文列（老大 20261203 要求）。
--
-- 现状问题：该表只有 Description / ToolTip 两列，被 AscensionCompat.cpp 直接写进
--   Spell.dbc 的 enUS 槽下发 —— 英文客户端也会看到中文，这是错的。
--
-- 本脚本只加列，不动任何现有数据：
--   DescriptionChs / ToolTipChs 存简体中文，服务端按会话语言选用；
--   原有的 Description / ToolTip 继续表示英文原文，英文客户端读它们。
--
-- 兼容已安装的数据库：information_schema 判断后再 ALTER，可重复执行。
-- By leewheel 20261203

SET @coa_spell_desc_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'coa_client_spell_description'
      AND COLUMN_NAME = 'DescriptionChs') = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `DescriptionChs` TEXT NULL COMMENT ''简体中文说明'' AFTER `Description`',
  'SELECT 1');
PREPARE coa_spell_desc_stmt FROM @coa_spell_desc_sql;
EXECUTE coa_spell_desc_stmt;
DEALLOCATE PREPARE coa_spell_desc_stmt;

SET @coa_spell_desc_sql = IF(
  (SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'coa_client_spell_description'
      AND COLUMN_NAME = 'ToolTipChs') = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `ToolTipChs` TEXT NULL COMMENT ''简体中文悬停提示'' AFTER `ToolTip`',
  'SELECT 1');
PREPARE coa_spell_desc_stmt FROM @coa_spell_desc_sql;
EXECUTE coa_spell_desc_stmt;
DEALLOCATE PREPARE coa_spell_desc_stmt;

-- End By leewheel
