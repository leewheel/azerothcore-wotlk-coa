-- 2026-12-03 归档：时空法师「时间暂停！」受到伤害会破控。
--
-- 来源：原 rev_20261201_01_chronomancer_time_out_break.sql（一直留在 pending_db_world 未归档）。
-- 内容逐条搬入，未改动数值。
--
-- 背景：时间暂停！（802229 / 803896 / 803897）写着「生效期间受到的伤害降低 $s1%，但受到任何直接伤害都可能中断效果」。
-- 各等级带 ProcChance 70，就是「可能」对应的 DBC 值；泰坦之凝视 804462（「你的时间暂停！不再因伤害中断」）
-- 说明「受伤会中断」是基础行为。
-- 原本没有任何机制在受伤时结束时间暂停！：没有打断标记、没有 spell_proc 行、也没有脚本。
--   ProcFlags 139944 = 受到近战自动攻击 0x8 | 受到近战伤害类法术 0x20 | 受到远程自动攻击 0x80 |
--     受到远程伤害类法术 0x200 | 受到无职业分类的负面法术 0x2000 | 受到魔法伤害类负面法术 0x20000；
--     PROC_FLAG_TAKEN_PERIODIC 未包含，所以持续伤害不会中断它。
--   SpellTypeMask 1 = 伤害，SpellPhaseMask 2 = 命中，HitMask 0 = 默认命中结果。
--   AttributesMask 2（PROC_ATTR_TRIGGERED_CAN_PROC）允许触发式的直接伤害法术计数。
--   Chance 70 即各等级的 ProcChance。
-- aura_ascension_time_out_break 会跳过持有泰坦之凝视的玩家并移除该等级；
-- rev_20260923_4804_time_out_cancel.sql 里的 linked-spell 行随后移除停滞状态 802228。
--
-- By leewheel 20261203

DELETE FROM `spell_proc` WHERE `SpellId` IN (802229, 803896, 803897);
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
`SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`,
`DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(802229, 0, 0, 0, 0, 0, 139944, 1, 2, 0, 2, 0, 0, 70, 0, 0),
(803896, 0, 0, 0, 0, 0, 139944, 1, 2, 0, 2, 0, 0, 70, 0, 0),
(803897, 0, 0, 0, 0, 0, 139944, 1, 2, 0, 2, 0, 0, 70, 0, 0);

DELETE FROM `spell_script_names` WHERE `spell_id` IN (802229, 803896, 803897)
  AND `ScriptName` = 'aura_ascension_time_out_break';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(802229, 'aura_ascension_time_out_break'),
(803896, 'aura_ascension_time_out_break'),
(803897, 'aura_ascension_time_out_break');

-- End By leewheel
