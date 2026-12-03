-- 2026-12-03 技能文本按语言覆盖：修正字段设计，划清两张表的职责。
--
-- 【Spell.dbc 真实结构（已逐字段核对服务端 DataDir/dbc/Spell.dbc）】
--   玩家能看到的本地化文本只有 4 组，每组 17 个语言槽（enUS,koKR,frFR,deDE,zhCN,enGB,zhTW,…）：
--     列号 136  Name            技能名
--     列号 153  NameSubtext     等级后缀 / 副标题（例如「等级 6」）
--     列号 170  Description     法术书里的技能说明
--     列号 187  AuraDescription 光环（buff/debuff）图标上的说明
--   除此之外 DBC 没有第五组文本字段（205 列以后都是数值，如 ManaCostPct、SchoolMask）。
--
-- 【初版错在哪】
--   20261203 初版建了 coa_client_spell_name，字段为 Name/Subtext/Description/ToolTip/Rank：
--     · Subtext 与 Rank 是同一列（153 NameSubtext），重复；
--     · ToolTip 在 DBC 里不存在，真实名字是 187 AuraDescription；
--     · Description 与旧表 coa_client_spell_description 功能完全重复。
--
-- 【最终分工：一张表只管一类文本，不重叠】
--   coa_client_spell_name        → 只管「名字类」：Name(136) + NameSubtext(153)
--   coa_client_spell_description → 只管「说明类」：Description(170) + AuraDescription(187)
--                                  其中 AuraDescription 在该表沿用历史列名 ToolTip；
--                                  中文列是 DescriptionChs / ToolTipChs（老大 20261203 新增）。
--
--   DescriptionChs / ToolTipChs 是老大明确要求保留的设计，本脚本只确保它们存在，绝不删除。
--
-- 【下发规则（AscensionCompat.cpp）】
--   中文会话：
--     Name / NameSubtext      取 coa_client_spell_name 的 zhCN 行 → 回落 DBC zhCN → 回落 enUS
--     Description / 光环说明   取 coa_client_spell_description 的 Chs 列 → 回落 DBC zhCN → 回落 enUS
--   英文会话：
--     Name / NameSubtext      恒取 DBC enUS（绝不显示中文）
--     Description / 光环说明   取 coa_client_spell_description 的英文列（上游数值修正）→ 回落 DBC enUS
--
-- By leewheel 20261203

-- 一、清掉初版错误设计的表（字段与 DBC 不符，且与 description 表功能重复）
DROP TABLE IF EXISTS `coa_client_spell_text_locale`;

-- 二、重建 coa_client_spell_name：只保留名字类两列，命名与 Spell.dbc 完全一致
DROP TABLE IF EXISTS `coa_client_spell_name`;
CREATE TABLE IF NOT EXISTS `coa_client_spell_name` (
  `ID`          INT UNSIGNED NOT NULL              COMMENT 'Spell.dbc 的 ID',
  `Locale`      VARCHAR(4)   NOT NULL              COMMENT '语言码：zhCN / zhTW / enUS …',
  `Name`        VARCHAR(255) NULL DEFAULT NULL     COMMENT '技能名，对应 Spell.dbc 第 136 列 Name',
  `NameSubtext` VARCHAR(255) NULL DEFAULT NULL     COMMENT '等级后缀/副标题，对应 Spell.dbc 第 153 列 NameSubtext（例如「等级 6」）',
  `UpdatedAt`   INT UNSIGNED NOT NULL DEFAULT 0    COMMENT '更新时间（unix 秒）',
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能名与等级后缀的按语言覆盖表；缺失则回落 Spell.dbc';

-- 三、确保旧表的两列中文存在（老大新增，功能保留）
--     用 information_schema 判断后条件式 ALTER，可重复执行。
SET @has_desc_chs = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'coa_client_spell_description'
    AND COLUMN_NAME = 'DescriptionChs');
SET @add_desc_chs = IF(@has_desc_chs = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `DescriptionChs` TEXT NULL COMMENT ''技能说明的中文版，仅中文会话使用'' AFTER `ToolTip`',
  'DO 0');
PREPARE add_desc_chs FROM @add_desc_chs;
EXECUTE add_desc_chs;
DEALLOCATE PREPARE add_desc_chs;

SET @has_tip_chs = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'coa_client_spell_description'
    AND COLUMN_NAME = 'ToolTipChs');
SET @add_tip_chs = IF(@has_tip_chs = 0,
  'ALTER TABLE `coa_client_spell_description` ADD COLUMN `ToolTipChs` TEXT NULL COMMENT ''光环说明的中文版，仅中文会话使用'' AFTER `DescriptionChs`',
  'DO 0');
PREPARE add_tip_chs FROM @add_tip_chs;
EXECUTE add_tip_chs;
DEALLOCATE PREPARE add_tip_chs;

-- End By leewheel
