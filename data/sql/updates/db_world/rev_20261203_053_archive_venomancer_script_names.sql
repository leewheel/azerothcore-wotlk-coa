-- 2026-12-03 归档：毒法师的脚本登记（4 条，解决启动期「脚本未分配」告警）。
--
-- 来源：以下 4 个文件一直留在 pending_db_world 未归档，导致：
--   1) C++ 里已实现的脚本没有数据库登记，启动时报 "Script named ... is not assigned in the database"；
--   2) 对应技能的实际修复对玩家完全无效。
--
--   rev_20261201_29_venomancer_miasma_target_cap.sql   -> 瘴气 570208 / 704347 目标上限
--   rev_20261201_31_venomancer_toxic_expulsion_target_cap.sql -> 毒液喷发 803202 目标上限
--   rev_20261201_32_venomancer_lethargy_dispel.sql      -> 倦怠 804979 驱散
--   rev_20261201_30_venomancer_brood_trap_player_root.sql -> 巢穴陷阱 803724 玩家定身
--
-- 内容逐条搬入，未改动任何数值。
--
-- By leewheel 20261203

-- 一、瘴气目标上限
DELETE FROM `spell_script_names` WHERE `spell_id` = 570208 AND `ScriptName` = 'aura_ascension_venomancer_miasma';
DELETE FROM `spell_script_names` WHERE `spell_id` = 570208 AND `ScriptName` = 'aura_ascension_venomancer_target_cap';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (570208, 'aura_ascension_venomancer_target_cap');
DELETE FROM `spell_script_names` WHERE `spell_id` = 704347 AND `ScriptName` = 'aura_ascension_venomancer_target_cap';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (704347, 'aura_ascension_venomancer_target_cap');

-- 二、毒液喷发目标上限
DELETE FROM `spell_script_names` WHERE `spell_id` = 803202 AND `ScriptName` = 'spell_ascension_venomancer_target_cap';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (803202, 'spell_ascension_venomancer_target_cap');

-- 三、倦怠驱散
DELETE FROM `spell_script_names` WHERE `spell_id` = 804979 AND `ScriptName` = 'aura_ascension_venomancer_lethargy';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (804979, 'aura_ascension_venomancer_lethargy');

-- 四、巢穴陷阱玩家定身
DELETE FROM `spell_script_names` WHERE `spell_id` = 803724 AND `ScriptName` = 'aura_ascension_venomancer_lifecycle';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (803724, 'aura_ascension_venomancer_lifecycle');

-- End By leewheel
