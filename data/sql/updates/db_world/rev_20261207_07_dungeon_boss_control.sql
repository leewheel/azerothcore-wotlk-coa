-- By leewheel 20261207 经典副本 boss 控制规则表（上游，从 pending 归档，注释与说明中文化）
-- 没有记录的首领在所有难度都放过坦克和治疗。
-- `rules`：1 放过坦克和治疗，2 放过单挑首领的玩家，0 不宽容，4 放过所有玩家；可组合。
-- `modes`：1 普通、2 英雄、4 大秘境、8 无尽风暴；15 表示全部。
CREATE TABLE IF NOT EXISTS `coa_dungeon_boss_control` (
    `entry` INT UNSIGNED NOT NULL,
    `rules` TINYINT UNSIGNED NOT NULL DEFAULT 1,
    `modes` TINYINT UNSIGNED NOT NULL DEFAULT 15,
    `comment` VARCHAR(255) NOT NULL DEFAULT '',
    PRIMARY KEY (`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

DELETE FROM `coa_dungeon_boss_control` WHERE `entry` IN (4275, 11487);
INSERT INTO `coa_dungeon_boss_control` (`entry`, `rules`, `modes`, `comment`) VALUES
(4275, 2, 15, '大法师阿鲁高：诅咒可以施加给坦克和治疗，但不施加给单挑的玩家'),
(11487, 3, 15, '法师卡伦崔斯：放过坦克和治疗，不控制单挑的玩家');
-- End By leewheel
