-- 鱼桶的存储表（角色库）：每个角色最多 2000 格，slot 0..1999。
-- 只有服务端自动钓鱼拾取流程会写入这张表；玩家没有任何把物品放进来的入口。
-- By leewheel 2026年12月13日
CREATE TABLE IF NOT EXISTS `coa_fish_bucket` (
    `guid` INT UNSIGNED NOT NULL COMMENT '角色 GUID',
    `slot` SMALLINT UNSIGNED NOT NULL COMMENT '格子序号 0..1999',
    `item_entry` INT UNSIGNED NOT NULL COMMENT '物品 entry',
    `count` INT UNSIGNED NOT NULL DEFAULT 1 COMMENT '堆叠数量',
    PRIMARY KEY (`guid`, `slot`),
    KEY `idx_guid` (`guid`)
) ENGINE = InnoDB DEFAULT CHARSET = utf8mb4 COMMENT = '自动钓鱼鱼桶收纳（2000 格）';

-- End By leewheel
