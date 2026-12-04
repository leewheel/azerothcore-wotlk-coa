-- By leewheel 20261205
-- 法术 954131 补 spell_proc 行：ProcFlags 16（受击时触发）、SpellTypeMask 1、100% 触发、无冷却。
-- 上游原脚本建了这行，缺了它该法术的触发判定不生效。
-- End By leewheel
DELETE FROM `spell_proc` WHERE `SpellId` = 954131;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(954131, 0, 0, 0, 0, 0, 16, 1, 2, 0, 0, 0, 0, 100, 0, 0);
