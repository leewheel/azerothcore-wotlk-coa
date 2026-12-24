-- By leewheel 20261224
-- 修复 2026.12.24 全量编译门禁 coa 国度 Errors.log 的两条报错：
--   一、9426017「Blizzard Ring」使用 CreatureDisplayID 9426002，缺 creature_model_info 行；
--   二、spell 561315 缺 spell_ascension_ranger_rusty_shiv 脚本绑定（上游 rev_20260907_03 已登记但未生效）。
-- 不改上游 SQL 原文，全部幂等。
-- End By leewheel

-- 一、补 9426002 的模型碰撞数据（display 与 model 由上游 rev_20261217_00 建立）
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`, `VerifiedBuild`)
SELECT 9426002, 0.3000, 1.5000, 0, 0, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `creature_model_info` WHERE `DisplayID` = 9426002);

-- 二、补 561315 的脚本绑定（与上游 rev_20260907_03_ranger_rusty_shiv.sql 一致）
DELETE FROM `spell_script_names` WHERE `spell_id` = 561315 AND `ScriptName` = 'spell_ascension_ranger_rusty_shiv';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES (561315, 'spell_ascension_ranger_rusty_shiv');
