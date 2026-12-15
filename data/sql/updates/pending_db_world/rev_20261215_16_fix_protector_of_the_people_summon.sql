-- By leewheel 20261215
-- 「保护人民者召唤」法术共有 5 条：ID 901547 自身，以及 313413 / 313750 / 317750 / 321750 四条
-- 同名的变体。它们在客户端 Spell.dbc 的第 71 列（Effect_1）= 28（召唤），
-- 第 110 列（EffectMiscValue_1）写死为 901547，即要求服务端按生物 entry 901547 落地。
-- 但服务端 creature_template 里从来没有 901547 这个条目，真正的模板只有 8096
-- （Protector of the People / The People's Militia，等级 40、阵营 11）。
-- 结果：玩家使用「人民民兵十字弩」系列物品召唤时静默失败，什么东西都不出现，
-- 并且每次施法都往 Errors.log 写一条
--   Creature::Create(): creature template (guidlow: ..., entry: 901547) does not exist.
-- 修法：按 8096 原样复制一份模板与显示模型给 901547，召唤物外观与行为跟原版一致，
-- 不动 8096 本身，也不改客户端 DBC（客户端那边本来就是对的）。
DROP TEMPORARY TABLE IF EXISTS `tmp_protector_template`;
CREATE TEMPORARY TABLE `tmp_protector_template` AS SELECT * FROM `creature_template` WHERE `entry` = 8096;
UPDATE `tmp_protector_template` SET `entry` = 901547;
DELETE FROM `creature_template` WHERE `entry` = 901547;
INSERT INTO `creature_template` SELECT * FROM `tmp_protector_template`;
DROP TEMPORARY TABLE `tmp_protector_template`;

-- 显示模型必须一起补，否则核心会报 does not have any existing display id in creature_template_model
DELETE FROM `creature_template_model` WHERE `CreatureID` = 901547;
INSERT INTO `creature_template_model`
    (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
SELECT 901547, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`
FROM `creature_template_model` WHERE `CreatureID` = 8096;
-- End By leewheel
