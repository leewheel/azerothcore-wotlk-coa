-- 2026-12-03 技能名与说明的中文覆盖表（老大 20261203 定的方案）。
--
-- 为什么需要这张表：
--   Spell.dbc 是客户端资源，服务端只能通过 SMSG_PATCH_SPELL 下发补丁行。
--   改动 DBC 的 enUS 槽会污染逻辑（服务端用 enUS 取名），所以中文必须单独存放。
--   现有 coa_client_spell_description 只有一列 Description/ToolTip，被直接写进 enUS 槽，
--   一旦填中文，英文客户端也会显示中文 —— 这是错的。
--
-- 本表的设计：
--   Locale 列区分语言（zhCN / zhTW / enUS ...），按客户端会话语言取用；
--   没有对应语言的行时，服务端回落到 DBC 原文，英文客户端永远看到英文。
--
--   ID            技能编号（对应 Spell.dbc 的 ID）
--   Locale        语言标记
--   Name          技能名（对应 Spell.dbc 的 Name 字段）
--   Subtext       副标题（对应 Spell.dbc 的 Subtext 字段，常见于「等级 6」这类）
--   Description   技能说明（法术书里技能名下方那段）
--   ToolTip       鼠标悬停提示
--   Rank          等级后缀（对应 Spell.dbc 的 Rank 字段，例如「等级 6」）
--
-- 只增不改的约定：仪表盘/补丁脚本按 (ID, Locale) 主键写入，不删除其它语言的行。
-- By leewheel 20261203

CREATE TABLE IF NOT EXISTS `coa_client_spell_name` (
  `ID`          INT UNSIGNED NOT NULL COMMENT 'Spell.dbc 的 ID',
  `Locale`      VARCHAR(4)   NOT NULL COMMENT 'zhCN / zhTW / enUS …',
  `Name`        VARCHAR(255) NULL DEFAULT NULL COMMENT '技能名',
  `Subtext`     VARCHAR(255) NULL DEFAULT NULL COMMENT '副标题',
  `Description` TEXT         NULL COMMENT '技能说明',
  `ToolTip`     TEXT         NULL COMMENT '鼠标悬停提示',
  `Rank`        VARCHAR(255) NULL DEFAULT NULL COMMENT '等级后缀文字',
  `UpdatedAt`   INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间',
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能名/说明的按语言覆盖表';

-- End By leewheel
