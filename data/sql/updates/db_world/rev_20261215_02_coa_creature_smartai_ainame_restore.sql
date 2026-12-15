-- By leewheel 20261215
-- 修复：老牌生物「有 SmartAI 脚本（smart_scripts.source_type=0）但 creature_template.AIName 为空」。
-- 模板没挂 SmartAI 时，核心给的是默认 AI，这些脚本永远不会执行（无任何日志报错）。
-- 涉及 8 个：Rokaro（10182）、Volatile/Crumbling/Searing Pillar（10186/10187/10188）、
-- Revanchion（14690）、Sethekk Spirit（18703）、Consortium Engineer（19673）、Infinity Blades（21271）。
-- 只补 ScriptName 也为空（纯 SmartAI 驱动）的行，不碰 C++ 脚本 AI 的生物；幂等，可重复执行。
-- End By leewheel

UPDATE `creature_template` ct
JOIN (
    SELECT DISTINCT `entryorguid`
    FROM `smart_scripts`
    WHERE `source_type` = 0
) s ON s.`entryorguid` = ct.`entry`
SET ct.`AIName` = 'SmartAI'
WHERE (ct.`AIName` IS NULL OR ct.`AIName` = '')
  AND (ct.`ScriptName` IS NULL OR ct.`ScriptName` = '');
