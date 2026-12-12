-- By leewheel 20261212
-- 阿扎尔集市（mod-azzar-faire）随包的模板数据有三处会在每次启动刷 Errors.log，
-- 逐条查过后都不是「服务端 bug」，是上游 SQL 里的数据没写全，这里一次修干净：
--
-- 1) 18 个 Portal 写成 type=22（GAMEOBJECT_TYPE_SPELLCASTER）但 data0=0（没有法术）：
--    加载时报 "Gameobject (Entry: xxxxx GoType: 22) have data0=0 but Spell (Entry 0) not exist"。
--    这批门的真实语义只是「按开关显隐」（AzzarFairePortal.cpp 只处理 phaseMask，不处理点击、
--    不施法；集市里点它本来就没反应），所以按装饰物 type=0 定义才对得上实现，改后行为不变。
--
-- 2) 92 个道具 AIName='SmartGameObjectAI' 但 smart_scripts 里没有对应行：
--    报 "has SmartGameobjectAI enabled but no SmartAI entries in the database"。
--    没有脚本行的 SmartAI 等于空转，置空 AIName 后行为完全一致，日志不再刷。
--    条件带 NOT EXISTS，将来上游补上 smart_scripts 时这些行自动不再命中。
--
-- 3) 12 个集市生物 unit_class=0（非法值）：
--    报 "has invalid unit_class (0) in creature_template. Set to 1 (CLASS_WARRIOR)"。
--    直接在数据里写成 1，别再靠核心每次启动兜底。
--    这批生物散在两段：2300000 段、371900-372200 段（Synix / Azzar Faire Assistant /
--    Beach Bar Manager / Barkeep Nazrim / Amadeus 这些集市 NPC 都是 70 级）。
--
-- 范围只限集市自己的 entry 段，不碰任何原版数据。
-- 幂等：全部按条件更新，重复执行影响 0 行。
-- End By leewheel

UPDATE `gameobject_template` gt
SET gt.`type` = 0
WHERE gt.`type` = 22
  AND gt.`data0` = 0
  AND (gt.`entry` BETWEEN 2300000 AND 2319999 OR gt.`entry` BETWEEN 9997100 AND 9997299);

UPDATE `gameobject_template` gt
SET gt.`AIName` = ''
WHERE gt.`AIName` = 'SmartGameObjectAI'
  AND (gt.`entry` BETWEEN 2300000 AND 2319999 OR gt.`entry` BETWEEN 9997100 AND 9997299)
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s
                  WHERE s.`entryOrGuid` = -gt.`entry` AND s.`source_type` = 1);

UPDATE `creature_template`
SET `unit_class` = 1
WHERE `unit_class` = 0
  AND (`entry` BETWEEN 2300000 AND 2319999
       OR `entry` BETWEEN 9997100 AND 9997299
       OR `entry` BETWEEN 371900 AND 372300);

-- 4) 4 个集市日常任务（Balance on the Island / Eliminate Carnivaruz / Clean Up the Moss /
--    The Sleeper's Misfit）Flags 里带了 QUEST_FLAGS_DAILY(4096)，但 quest_template_addon.SpecialFlags
--    没带 QUEST_SPECIAL_FLAGS_REPEATABLE(1)，核心每次启动都要「帮你补上」并打一行 Errors：
--    "Daily Quest xxxxxxx not marked as repeatable in `SpecialFlags`, added."
--    数据里补齐，日志不再刷；对玩家行为无变化（核心原本就已经在内存里补了）。
UPDATE `quest_template_addon` a
JOIN `quest_template` q ON q.`ID` = a.`ID`
SET a.`SpecialFlags` = a.`SpecialFlags` | 1
WHERE q.`ID` BETWEEN 1650000 AND 1659999
  AND (q.`Flags` & 4096) <> 0
  AND (a.`SpecialFlags` & 1) = 0;
