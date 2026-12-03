-- 2026-12-03 修正：时间暂停！的 spell_proc 去掉多余的 SpellPhaseMask。
--
-- 054 归档时照上游原值写了 SpellPhaseMask = 2，但本仓核心只在该 proc 属于「造成伤害」类
-- （REQ_SPELL_PHASE_PROC_FLAG_MASK，即 SPELL_PROC_FLAG_MASK & DONE_HIT_PROC_FLAG_MASK）时才使用这个掩码。
-- 139944 全部是「受到伤害」类（TAKEN_*），因此启动时报：
--   spell_proc table entry for SpellId 802229 has `SpellPhaseMask` value defined,
--   but it won't be used for defined `ProcFlags` value
--
-- 这三条 proc 的语义就是「受到直接伤害后触发」，不依赖施法阶段判定，把 SpellPhaseMask 置 0
-- 既消除告警，也不改变行为。HitMask 保留（TAKEN 类 proc 合法使用）。
--
-- By leewheel 20261203

UPDATE `spell_proc` SET `SpellPhaseMask` = 0
WHERE `SpellId` IN (802229, 803896, 803897);

-- End By leewheel
