-- 2026-12-03 建立技能名/等级后缀的按语言覆盖表。
--
-- 为什么需要这张表：
--   Spell.dbc 是客户端资源，服务端只能靠 SMSG_PATCH_SPELL 下发补丁行；
--   改 DBC 的 enUS 槽会污染服务端逻辑（服务端与机器人都用 enUS 取名施法），
--   所以中文必须单独存放，由客户端按自己的语言设置选用。
--
-- 字段与 Spell.dbc 的真实结构一一对应（已逐字段核对正本 DBC）：
--   `Name`        对应第 136 列 Name            技能名
--   `NameSubtext` 对应第 153 列 NameSubtext     等级后缀 / 副标题（例如「等级 6」）
-- 说明类（第 170 列 Description、第 187 列 AuraDescription）不放这张表，
-- 走 `coa_client_spell_description` 的 `DescriptionChs` / `ToolTipChs`，两张表职责不重叠。
--
-- 取用规则：本表本语言行 -> Spell.dbc 的 zhCN 槽 -> Spell.dbc 的 enUS 原文。
--   任一字段为 NULL 表示「该语言这一项沿用 DBC」。
--   机器人账号不下发本表内容，机器人始终读 DBC 英文列。
--
-- 当前不写入任何行：中文技能名由客户端 Spell.dbc 的 zhCN 槽兜底（覆盖率 100%）。
-- 这张表留作按语言微调技能名的入口，后续需要时按 (ID, Locale) 主键追加。
--
-- By leewheel 20261203

CREATE TABLE IF NOT EXISTS `coa_client_spell_name` (
  `ID`          INT UNSIGNED NOT NULL           COMMENT 'Spell.dbc 的 ID',
  `Locale`      VARCHAR(4)   NOT NULL           COMMENT '语言码：zhCN / zhTW / enUS …',
  `Name`        VARCHAR(255) NULL DEFAULT NULL  COMMENT '技能名，对应 DBC 第 136 列 Name',
  `NameSubtext` VARCHAR(255) NULL DEFAULT NULL  COMMENT '等级后缀/副标题，对应 DBC 第 153 列 NameSubtext',
  `UpdatedAt`   INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '更新时间（unix 秒）',
  PRIMARY KEY (`ID`, `Locale`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='技能名与等级后缀的按语言覆盖表；缺失则回落 Spell.dbc';

-- End By leewheel
