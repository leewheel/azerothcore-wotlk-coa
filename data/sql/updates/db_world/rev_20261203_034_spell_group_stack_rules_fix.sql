-- 2026-12-03 补 4 条 SpellGroup 的叠加规则，消除启动期告警。
--
-- 现象：worldserver 启动时 Errors.log 报
--   SpellGroup id 1075 / 1077 / 1079 / 1080 listed in `spell_group` does not exist
-- 实际是这 4 个组在 spell_group 有成员行，但 spell_group_stack_rules 里没有对应规则行，
-- 核心读不到规则就当成「组不存在」告警。
--
-- 这 4 组对应的技能：
--   1075 -> 1243  挑衅（Taunt）
--   1077 -> 14752 神圣新星（Divine Spirit）
--   1079 -> 1126  霜甲术（Frost Armor）
--   1080 -> 1459  奥术智力（Arcane Intellect）
-- 这些都是常规增益/减益技能，同类效果不应叠加，所以叠加规则取 1（不叠加）。
-- 只补规则行，不动 spell_group 里的成员。
--
-- 幂等：用 ON DUPLICATE KEY UPDATE。若库里已经有这几行（例如重试更新、或本脚本被执行两次），
-- 直接覆盖成同样的值而不会报 Duplicate entry（2026-12-03 实弹：首次导入中断后重试即踩此坑）。
--
-- By leewheel 20261203

INSERT INTO `spell_group_stack_rules` (`group_id`, `stack_rule`) VALUES
(1075, 1),
(1077, 1),
(1079, 1),
(1080, 1)
ON DUPLICATE KEY UPDATE `stack_rule` = VALUES(`stack_rule`);

-- End By leewheel
