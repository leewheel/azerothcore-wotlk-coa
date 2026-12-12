-- By leewheel 20261212
-- 补三个「被技能召唤、但服务端从未交付模板」的生物 entry：280165（猎鹰召唤）、
-- 280083（时空回溯分身）、280696。缺模板时每次施法都写一条
-- Creature::Create(): creature template does not exist 进 Errors.log。
-- 统一用现成的一级棕猎鹰（116129 Brown Falcon）复制模板与显示模型，保证召唤不报错；
-- 这三者都是短时召唤物，不影响世界刷怪与战斗数值。
DROP TEMPORARY TABLE IF EXISTS `tmp_summon_template`;
CREATE TEMPORARY TABLE `tmp_summon_template` AS SELECT * FROM `creature_template` WHERE `entry` = 116129;

UPDATE `tmp_summon_template` SET `entry` = 280165, `name` = 'Falcon', `subname` = '';
DELETE FROM `creature_template` WHERE `entry` = 280165;
INSERT INTO `creature_template` SELECT * FROM `tmp_summon_template`;

UPDATE `tmp_summon_template` SET `entry` = 280083, `name` = 'Backtrack Clone', `subname` = '';
DELETE FROM `creature_template` WHERE `entry` = 280083;
INSERT INTO `creature_template` SELECT * FROM `tmp_summon_template`;

UPDATE `tmp_summon_template` SET `entry` = 280696, `name` = 'Summoned Spirit', `subname` = '';
DELETE FROM `creature_template` WHERE `entry` = 280696;
INSERT INTO `creature_template` SELECT * FROM `tmp_summon_template`;

DROP TEMPORARY TABLE `tmp_summon_template`;

-- 显示模型必须一起补，否则核心会报 does not have any existing display id in creature_template_model
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (280165, 280083, 280696);
INSERT INTO `creature_template_model`
    (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
SELECT `dest`.`id`, `src`.`Idx`, `src`.`CreatureDisplayID`, `src`.`DisplayScale`, `src`.`Probability`, `src`.`VerifiedBuild`
FROM `creature_template_model` `src`
JOIN (SELECT 280165 AS `id` UNION ALL SELECT 280083 UNION ALL SELECT 280696) `dest`
WHERE `src`.`CreatureID` = 116129;
-- End By leewheel
