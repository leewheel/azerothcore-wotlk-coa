-- By leewheel 20261216
-- 修掉上游 rev_20261216_10_mythic_classic_dungeon_abilities.sql 带入的启动数据报错（Errors.log 4389 字节）。
-- 不改上游 SQL 原文，这里另建幂等修复：
--   1) 4 个纯逻辑单位（奥术宝珠/红绿蓝药剂）的模型 ID 在客户端 DBC 里不存在，
--      「No model data exist for CreatureDisplayID」→ 换成同批已验证有效的宝珠模型 64748。
--   2) 20 个新增生物 speed_walk/speed_run 写成 0（无效值，核心每次启动都会改并写日志）
--      → 改成表默认值 1 / 1.14286。
--   3) 9980029/9980033/9980047 的 difficulty_entry_1/2 指向原版怪的 ID
--      （108921/208921/111318/211318/111441/211441），造成「already listed as difficulty_entry_*」
--      和 faction 不一致两类报错 → 这三个新增怪本身就是独立单位，清掉全部错误难度链接
--      （原版怪的链接与 faction 分毫不动）。注意 _1 与 _2 都要清，缺一个都会继续报错。
--   4) creature_loot_template 里 14349/114349/214349 三条无引用掉落项 → 删掉（不影响任何实际掉落）。
-- 按主键/条件 UPDATE、DELETE，幂等。
START TRANSACTION;

UPDATE `creature_template_model` SET `CreatureDisplayID` = 64748
WHERE `CreatureID` IN (9980040, 9980044, 9980045, 9980046)
  AND `CreatureDisplayID` IN (128971, 129309, 129303, 129301);

UPDATE `creature_template` SET `speed_walk` = 1, `speed_run` = 1.14286
WHERE `entry` BETWEEN 9980001 AND 9980048 AND (`speed_walk` = 0 OR `speed_run` = 0);

UPDATE `creature_template` SET `difficulty_entry_1` = 0, `difficulty_entry_2` = 0, `difficulty_entry_3` = 0
WHERE `entry` IN (9980029, 9980033, 9980047)
  AND (`difficulty_entry_1` IN (108921, 111318, 111441)
       OR `difficulty_entry_2` IN (208921, 211318, 211441)
       OR `difficulty_entry_3` <> 0);

DELETE FROM `creature_loot_template` WHERE `Entry` IN (14349, 114349, 214349);

COMMIT;
-- End By leewheel
