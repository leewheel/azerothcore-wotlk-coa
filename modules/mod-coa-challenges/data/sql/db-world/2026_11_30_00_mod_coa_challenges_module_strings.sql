-- mod-coa-challenges：上游 #14213 Cursed!（诅咒）挑战的玩家可见消息与 GM 命令输出纳入 module_string 体系。
-- 原来全部硬编码英文：降临警告 6 条、等级标签 4 条、GM 调试命令 14 条，共 24 条。
-- 只增不改：197~220，接在既有 196 之后。
-- By leewheel 20261130

INSERT IGNORE INTO `module_string` (`module`, `id`, `string`) VALUES
('mod-coa-challenges', 197, 'The curse stirs... {} {} strikes in {} seconds!'),
('mod-coa-challenges', 198, 'Fate twists against you: {} {} lands in {} seconds!'),
('mod-coa-challenges', 199, 'A shadow gathers around you. {} {} will strike in {} seconds!'),
('mod-coa-challenges', 200, '{} {} strikes in {} seconds!'),
('mod-coa-challenges', 201, 'Brace yourself! {} {} lands in {} seconds!'),
('mod-coa-challenges', 202, 'The curse is upon you: {} {} in {} seconds!'),
('mod-coa-challenges', 203, 'Nuisance'),
('mod-coa-challenges', 204, 'Hindrance'),
('mod-coa-challenges', 205, 'Control'),
('mod-coa-challenges', 206, 'Lethal'),
('mod-coa-challenges', 207, 'Cursed: player ''{}'' is not online or {} is not a pool curse.'),
('mod-coa-challenges', 208, 'Cursed: {} cannot roll at level {}.'),
('mod-coa-challenges', 209, 'Cursed: ''{}'' is not on a Cursed! run.'),
('mod-coa-challenges', 210, 'Cursed: next {} roll for {} is {}.'),
('mod-coa-challenges', 211, 'Cursed: presence must be auto, present or absent.'),
('mod-coa-challenges', 212, 'Cursed: player ''{}'' is not online.'),
('mod-coa-challenges', 213, 'Cursed: presence for {} is {}.'),
('mod-coa-challenges', 214, 'Cursed: reply must be minor, major or unrelated.'),
('mod-coa-challenges', 215, 'Cursed: no {} request was sent in the current time-sync sequence.'),
('mod-coa-challenges', 216, 'Cursed: reply {} sent for {}.'),
('mod-coa-challenges', 217, 'Cursed: expect needs an online player and the minor or major lane.'),
('mod-coa-challenges', 218, 'Cursed: phase must be gap, warning or active.'),
('mod-coa-challenges', 219, 'Cursed: {} lane of {} is phase {} with curse {}, expected {} {}.'),
('mod-coa-challenges', 220, 'Cursed: {} lane of {} is {} with curse {}.');

INSERT IGNORE INTO `module_string_locale` (`module`, `id`, `locale`, `string`) VALUES
('mod-coa-challenges', 197, 'zhCN', '诅咒开始涌动…… {} {} 将在 {} 秒后降临！'),
('mod-coa-challenges', 198, 'zhCN', '命运与你作对：{} {} 将在 {} 秒后落下！'),
('mod-coa-challenges', 199, 'zhCN', '阴影在你周围聚集。{} {} 将在 {} 秒后袭来！'),
('mod-coa-challenges', 200, 'zhCN', '{} {} 将在 {} 秒后袭来！'),
('mod-coa-challenges', 201, 'zhCN', '做好准备！{} {} 将在 {} 秒后落下！'),
('mod-coa-challenges', 202, 'zhCN', '诅咒已缠上你：{} {} 将在 {} 秒内生效！'),
('mod-coa-challenges', 203, 'zhCN', '骚扰'),
('mod-coa-challenges', 204, 'zhCN', '阻碍'),
('mod-coa-challenges', 205, 'zhCN', '控制'),
('mod-coa-challenges', 206, 'zhCN', '致命'),
('mod-coa-challenges', 207, 'zhCN', '诅咒：玩家 ''{}'' 不在线，或 {} 不是诅咒池中的技能。'),
('mod-coa-challenges', 208, 'zhCN', '诅咒：{} 无法在 {} 级抽取。'),
('mod-coa-challenges', 209, 'zhCN', '诅咒：''{}'' 不在「诅咒！」挑战中。'),
('mod-coa-challenges', 210, 'zhCN', '诅咒：{} 的下一次 {} 抽取结果是 {}。'),
('mod-coa-challenges', 211, 'zhCN', '诅咒：presence 参数必须是 auto、present 或 absent。'),
('mod-coa-challenges', 212, 'zhCN', '诅咒：玩家 ''{}'' 不在线。'),
('mod-coa-challenges', 213, 'zhCN', '诅咒：{} 的 presence 已设为 {}。'),
('mod-coa-challenges', 214, 'zhCN', '诅咒：reply 参数必须是 minor、major 或 unrelated。'),
('mod-coa-challenges', 215, 'zhCN', '诅咒：本次时间同步序列中没有发送过 {} 请求。'),
('mod-coa-challenges', 216, 'zhCN', '诅咒：已为 {} 发送 reply {}。'),
('mod-coa-challenges', 217, 'zhCN', '诅咒：expect 需要一个在线玩家，且 lane 必须是 minor 或 major。'),
('mod-coa-challenges', 218, 'zhCN', '诅咒：phase 参数必须是 gap、warning 或 active。'),
('mod-coa-challenges', 219, 'zhCN', '诅咒：{} 的 {} 线当前 phase 为 {}、诅咒为 {}，期望 {} {}。'),
('mod-coa-challenges', 220, 'zhCN', '诅咒：{} 的 {} 线为 {}，诅咒为 {}。');

-- End By leewheel
