-- 2026-12-03 归档：星语者「流水」触发几率。
-- 来源：原 rev_20261202_60_starcaller_flow_of_waters_chance.sql（一直留在 pending_db_world 未归档）。
--
-- 背景：流水 560539「用月之箭矢造成爆击时，提高附近一名友方的最大法力值……」。
-- 实战中每次爆击的月之箭矢（803925）都会送出猫头鹰 560634，普通命中则不出；
-- 三份战斗日志（2026-08-23，同一名星语者）记录 15 次爆击紧接 15 次 560634 施加，
-- 两次间隔 1.16 秒，另有 12 次普通命中无一次触发。Spell.dbc 的 ProcChance 是 35。
-- rev_20260919_20 曾把 560539 的 spell_proc.Chance 设为 0，SpellMgr::LoadSpellProcs 会用 ProcChance 回填，
-- 所以服务端按 35% 掷骰。改成 100 后，凡是光环脚本接受的爆击月之箭矢都会送出猫头鹰。
-- 该行保留 rev_20260909_06 写入的 ProcFlags、各类掩码与命中掩码，只改 Chance，UPDATE 可重复执行。
-- 本文件编号排在 rev_20260919_20 之后，所以最终生效的是这里的值。
--
-- By leewheel 20261203

UPDATE `spell_proc` SET `Chance` = 100 WHERE `SpellId` = 560539;

-- End By leewheel
