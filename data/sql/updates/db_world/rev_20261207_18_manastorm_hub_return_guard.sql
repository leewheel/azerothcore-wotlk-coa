-- Manastorm 阵亡回传锚点守卫：保证部落侧（team_id = 1）永远指向一个真实存在的传送台。
--
-- 背景：ManastormDataStore::LoadHubReturns() 要求 manastorm_hub_return 恰好两行，
-- 且两行的 gameobject_guid 都能在 gameobject 表里以 id = 20832（Teleport Pad）JOIN 上。
-- 只要有一行指到不存在的 guid，就会打出
--   "Manastorm hub returns require exactly two valid rows ... valid resolved rows=1"
-- 与 "Manastorm datastore failed to load"，模块整体不可用（.manastorm start 报错），
-- 门禁也会因为 Server.log 出现 ERROR 而不通过。
--
-- 联盟侧（team_id = 0 -> 6901535）由模块 base SQL 12_manastorm_hub_spawns.sql 维护，
-- 用 NOT EXISTS 守卫、从不删除，因此稳定；脆弱的是部落侧，历史上被三个文件来回改指：
--   rev_20261028_10_manastorm_orgrimmar_hub_pad.sql      先 DELETE 6901539 再按原坐标重建，并把 team 1 指 6901539
--   zzzz_rev_20261112_01_manastorm_horde_hub_return.sql  再把 team 1 写死回 6901539
-- 这两处都是无条件的 DELETE + INSERT：一旦有任何来源把 6901539 删掉，
-- 它们就会把映射表钉在一个已不存在的 guid 上，且覆盖掉原本正确的映射。
--
-- 本文件排在上述所有文件之后执行，只在"当前指向已经失效"时才动手，可选回退顺序为
--   6901539（我方现有） -> 6901536（模块 base 的 @MS_ORG_PORTAL_GUID） -> 6901700（机器人专用分支的唯一部落台）
-- 三者都不存在时不碰表，交给门禁报错暴露问题，绝不写入假 guid。
-- 可重复执行，命中正常状态时为空操作。
--
-- By leewheel 2026年12月7日

-- 第一步：team 1 当前指向的 guid 已不存在（或不是传送台）时，回退到模块规范的 6901536。
UPDATE `manastorm_hub_return`
SET `gameobject_guid` = 6901536
WHERE `team_id` = 1
  AND `gameobject_guid` = 6901539
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901539 AND `id` = 20832)
  AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901536 AND `id` = 20832);

-- 第二步：6901536 也不在（机器人专用分支只保留 6901700 的情况）时，回退到 6901700。
UPDATE `manastorm_hub_return`
SET `gameobject_guid` = 6901700
WHERE `team_id` = 1
  AND `gameobject_guid` = 6901539
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901539 AND `id` = 20832)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901536 AND `id` = 20832)
  AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901700 AND `id` = 20832);

-- 第三步：连 team 1 这一行都被删掉了（配置行数只有 1）时，按同样的优先顺序补回一行。
INSERT INTO `manastorm_hub_return` (`team_id`, `gameobject_guid`, `z_offset`)
SELECT 1, 6901539, 1.0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `manastorm_hub_return` WHERE `team_id` = 1)
  AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901539 AND `id` = 20832);

INSERT INTO `manastorm_hub_return` (`team_id`, `gameobject_guid`, `z_offset`)
SELECT 1, 6901536, 1.0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `manastorm_hub_return` WHERE `team_id` = 1)
  AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901536 AND `id` = 20832);

INSERT INTO `manastorm_hub_return` (`team_id`, `gameobject_guid`, `z_offset`)
SELECT 1, 6901700, 1.0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `manastorm_hub_return` WHERE `team_id` = 1)
  AND EXISTS (SELECT 1 FROM `gameobject` WHERE `guid` = 6901700 AND `id` = 20832);

-- End By leewheel
