-- By leewheel 20261225
-- 合并上游后为 rev_20261222_41_dungeon_dot_debuffs.sql 新增的法术补齐中文槽
-- 只写中文槽、不动英文列；按主键 UPDATE，幂等

UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '过载爆裂',
    `Description_Lang_zhCN` = '伤害在 3 秒内结算。',
    `AuraDescription_Lang_zhCN` = '每秒受到暗影伤害。'
WHERE `ID` = 9985455;

UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '阿拉格尔之怒',
    `Description_Lang_zhCN` = '伤害在 3 秒内结算。',
    `AuraDescription_Lang_zhCN` = '每秒受到暗影伤害。'
WHERE `ID` = 9985456;
-- End By leewheel
