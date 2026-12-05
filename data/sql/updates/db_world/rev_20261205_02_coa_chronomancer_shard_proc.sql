-- By leewheel 20261205
-- 时空法师（Chronomancer）的彩色碎片触发配置重建。
-- 来源：上游 rev_17964162925445614（Chronomancer 第二批）。
-- 幂等处理：先按 SpellId 删除旧配置再插入唯一一份，重复执行结果一致，不会累加多行。
USE `acore_world`;

DELETE FROM `spell_proc` WHERE `SpellId` = 520168;

INSERT INTO `spell_proc`
  (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
   `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`,
   `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`)
VALUES
  (520168, 0, 28, 0, 0, 1024, 65536, 7, 1, 0, 8, 0, 0, 100, 0, 1);
-- End By leewheel
