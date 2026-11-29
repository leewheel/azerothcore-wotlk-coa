-- By leewheel 2026年11月29日
-- Errors.log 治理：本轮上游合并后剩余的一处 spell_proc 掩码告警
-- SpellId 806723 的 ProcFlags = 139944 不包含相位事件位，校验（SpellMgr.cpp）判定 SpellPhaseMask 不会被使用，
-- 属于无效配置；清零不改变任何游戏行为（该掩码本来就不生效）。
-- End By leewheel 2026年11月29日

UPDATE `spell_proc` SET `SpellPhaseMask` = 0
WHERE `SpellId` = 806723 AND `SpellPhaseMask` <> 0;

-- 第二处：creature_loot_template 的 Reference 出现负值 -34377（萨塔里奥 31311 的第五格）。
-- Reference 指向 reference_loot_template.Entry，负值无效，服务端读取时报
-- 「Incorrect value '-34377' for type 'unsigned int'」并写 Errors.log。
-- 该格本就是直接掉「Scroll of Knowledge: Tomes」(item 5)，Reference 置 0 表示不引用模板，与原意一致。
UPDATE `creature_loot_template` SET `Reference` = 0
WHERE `Entry` = 31311 AND `Item` = 5 AND `Reference` = -34377;

-- 第三处：把上面那格 Reference 修正后，reference_loot_template 里的 34377 变成孤儿
-- （Entry 34377 的 3 行掉率都是 0，且 creature/gameobject/item/reference/附魔/采集/钓鱼/偷窃/邮件
-- 各掉落表都无人引用它），服务端会报
-- 「Table 'reference_loot_template' Entry 34377 isn't reference id and not referenced from loot, and thus useless.」
-- 清掉这 3 行无用数据，不改变任何掉落行为。
DELETE FROM `reference_loot_template` WHERE `Entry` = 34377;


