-- 2026-12-03 归档：祖尔格拉布毒箭齐发补 DoT 与难度行。
--
-- 来源：原 rev_20261201_00_zul_gurub_poison_volley_dot.sql（一直留在 pending_db_world 未归档，
-- 导致玩家从未收到该修复）。本次手工归档进正式目录，内容按原文逐条搬入，未改动任何数值。
--
-- 背景：Razzashi Venombrood 的毒箭齐发（2118914）只是载体，命中每个目标都应附带中毒（2118915），
-- 与实战日志一致。另外该毒没有难度行，英雄/神话/飞升难度会错用普通难度法术。
--
-- By leewheel 20261203

DELETE FROM `spell_linked_spell` WHERE `spell_trigger` = 2118914 AND `spell_effect` = 2118915 AND `type` = 1;
INSERT INTO `spell_linked_spell` (`spell_trigger`, `spell_effect`, `type`, `comment`)
VALUES (2118914, 2118915, 1, '毒箭齐发 - 命中每个目标时附带其中毒效果');

DELETE FROM `spelldifficulty_dbc` WHERE `ID` = 72452;
INSERT INTO `spelldifficulty_dbc` (`ID`, `DifficultySpellID_1`, `DifficultySpellID_2`, `DifficultySpellID_3`,
`DifficultySpellID_4`) VALUES (72452, 2118915, 2118916, 2118917, 2118918);

-- End By leewheel
