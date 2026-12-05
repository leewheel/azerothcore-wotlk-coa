-- By leewheel 20261205
-- 机枪（Gatling Gun）的穿刺增效：让它的穿刺命中可以在触发型法术上生效。
-- 来源：上游 rev_1796411901192830600（Tinker 第七批）。
-- 幂等处理：用位运算只置位不清除，重复执行结果不变。
USE `acore_world`;

UPDATE `spell_proc`
SET `AttributesMask` = `AttributesMask` | 2
WHERE `SpellId` = 653235 AND (`AttributesMask` & 2) = 0;
-- End By leewheel
