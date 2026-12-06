-- By leewheel 20261207 副本难度：给 coa_boss_leash 加难度掩码列（上游，从 pending 归档）
-- 掩码含义：1 普通、2 英雄、4 大秘境、8 无尽风暴。
-- `modes`：首领离开区域时重置的难度；默认 6（英雄+大秘境）保持原有规则。
-- `target_modes`：目标离开区域时也重置的难度；替代旧的 `target`（1 表示全部难度）。
-- 每一步都先判断列是否存在，重复执行安全；旧 target 列的数据迁过去后再删除。
SELECT IF(NOT EXISTS (SELECT 1 FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_boss_leash'
            AND `COLUMN_NAME` = 'modes'),
    "ALTER TABLE `coa_boss_leash` ADD COLUMN `modes` TINYINT UNSIGNED NOT NULL DEFAULT 6 "
        "COMMENT '首领离开区域时重置的难度：1 普通、2 英雄、4 大秘境、8 无尽风暴' "
        "AFTER `radius`",
    'DO 0') INTO @coa_boss_leash_modes;
PREPARE `coa_boss_leash_modes` FROM @coa_boss_leash_modes;
EXECUTE `coa_boss_leash_modes`;
DEALLOCATE PREPARE `coa_boss_leash_modes`;

SELECT IF(NOT EXISTS (SELECT 1 FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_boss_leash'
            AND `COLUMN_NAME` = 'target_modes'),
    "ALTER TABLE `coa_boss_leash` ADD COLUMN `target_modes` TINYINT UNSIGNED NOT NULL DEFAULT 0 "
        "COMMENT '目标离开区域时也重置的难度；0 表示不重置' AFTER `modes`",
    'DO 0') INTO @coa_boss_leash_target_modes;
PREPARE `coa_boss_leash_target_modes` FROM @coa_boss_leash_target_modes;
EXECUTE `coa_boss_leash_target_modes`;
DEALLOCATE PREPARE `coa_boss_leash_target_modes`;

SELECT IF(EXISTS (SELECT 1 FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_boss_leash'
            AND `COLUMN_NAME` = 'target'),
    "UPDATE `coa_boss_leash` SET `target_modes` = IF(`target` = 1, 15, 0)",
    'DO 0') INTO @coa_boss_leash_target_migrate;
PREPARE `coa_boss_leash_target_migrate` FROM @coa_boss_leash_target_migrate;
EXECUTE `coa_boss_leash_target_migrate`;
DEALLOCATE PREPARE `coa_boss_leash_target_migrate`;

SELECT IF(EXISTS (SELECT 1 FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE() AND `TABLE_NAME` = 'coa_boss_leash'
            AND `COLUMN_NAME` = 'target'),
    "ALTER TABLE `coa_boss_leash` DROP COLUMN `target`",
    'DO 0') INTO @coa_boss_leash_target_drop;
PREPARE `coa_boss_leash_target_drop` FROM @coa_boss_leash_target_drop;
EXECUTE `coa_boss_leash_target_drop`;
DEALLOCATE PREPARE `coa_boss_leash_target_drop`;
-- End By leewheel
