-- By leewheel 20261207 世界首领：移除战后传送门（上游修复，从 pending 归档）
-- 只清掉带 coa 出口脚本的那批传送门，其他 ScriptName 不动；重复执行结果一致。
UPDATE `gameobject_template` SET `ScriptName` = '' WHERE `entry` IN (64601, 978074, 978078, 978081, 978091, 978096, 978071)
  AND `ScriptName` LIKE 'go\_%\_exit\_coa';
-- End By leewheel
