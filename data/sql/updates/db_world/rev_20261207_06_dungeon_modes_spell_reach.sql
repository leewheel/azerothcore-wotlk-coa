-- By leewheel 20261207 副本难度：给 coa_dungeon_spell_reach 加难度掩码列（上游，从 pending 归档）
-- 一条修正只在掩码对应的难度生效：1 普通、2 英雄、4 大秘境、8 无尽风暴；15 表示全部。
-- 已有行默认 15，行为不变。列已存在时跳过 ALTER，重复执行安全。
SELECT IF(NOT EXISTS (SELECT 1 FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_dungeon_spell_reach'
            AND `COLUMN_NAME` = 'modes'),
    "ALTER TABLE `coa_dungeon_spell_reach` ADD COLUMN `modes` TINYINT UNSIGNED NOT NULL DEFAULT 15 "
        "COMMENT '生效难度：1 普通、2 英雄、4 大秘境、8 无尽风暴；15 全部' AFTER `line_of_sight`",
    'DO 0') INTO @coa_dungeon_spell_reach_modes;
PREPARE `coa_dungeon_spell_reach_modes` FROM @coa_dungeon_spell_reach_modes;
EXECUTE `coa_dungeon_spell_reach_modes`;
DEALLOCATE PREPARE `coa_dungeon_spell_reach_modes`;
-- End By leewheel
