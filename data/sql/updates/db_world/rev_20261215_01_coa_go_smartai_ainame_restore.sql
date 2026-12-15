-- By leewheel 20261215
-- 修复：COA 新增任务互动对象「有 SmartAI 脚本（smart_scripts.source_type=1）但 gameobject_template.AIName 为空」。
-- 模板没挂 SmartGameObjectAI 时，核心创建的是默认 GameObjectAI，这些脚本永远不会执行：
-- 玩家点了没反应，日志也不会报错。幽影谷「圣餐盛宴」的 Offering Bowl（2300513）就是这种，
-- 同类还有 66 个（失落书页、图腾、线索物件、楼梯、传送门等）。
-- 只补 ScriptName 为空（纯 SmartAI 驱动）的行，不碰 C++ 脚本 AI 的对象；幂等，可重复执行。
-- End By leewheel

UPDATE `gameobject_template` gt
JOIN (
    SELECT DISTINCT `entryorguid`
    FROM `smart_scripts`
    WHERE `source_type` = 1
) s ON s.`entryorguid` = gt.`entry`
SET gt.`AIName` = 'SmartGameObjectAI'
WHERE (gt.`AIName` IS NULL OR gt.`AIName` = '')
  AND (gt.`ScriptName` IS NULL OR gt.`ScriptName` = '');
