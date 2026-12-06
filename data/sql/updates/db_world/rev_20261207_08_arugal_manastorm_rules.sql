-- By leewheel 20261207 影牙城堡 阿鲁高 在无尽风暴难度的规则（上游，从 pending 归档）
-- 普通/英雄/大秘境：诅咒可施加给任何玩家（含单挑者）；无尽风暴：不施加给任何玩家（rules 4，modes 8）。
UPDATE `coa_dungeon_boss_control` SET `rules` = 4, `modes` = 8,
    `comment` = '大法师阿鲁高·无尽风暴：诅咒不魅惑任何玩家' WHERE `entry` = 4275;

-- 目标离开巢穴时不再重置（所有难度）。无尽风暴里他留在桌前：mod-manastorm-endless 在仇恨时
-- 关掉了战斗移动，替代了 SmartAI 的 9015 行；普通/英雄/大秘境保留原有战斗移动直到 50% 传送。
UPDATE `coa_boss_leash` SET `target_modes` = 0 WHERE `entry` = 4275;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 4275 AND `source_type` = 0 AND `id` = 9015;
-- End By leewheel
