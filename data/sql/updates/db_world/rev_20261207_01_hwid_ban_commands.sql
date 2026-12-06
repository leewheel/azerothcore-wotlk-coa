-- By leewheel 20261207 上游新增硬件码封禁命令；命令帮助原文是英文，这里改成中文
-- 从 pending_db_world 归档到这里，DELETE + INSERT 保证重复执行结果一致。
DELETE FROM `command` WHERE `name` IN ('ban hwid', 'unban hwid');
INSERT INTO `command` (`name`, `security`, `help`) VALUES
('ban hwid', 2, '用法：.ban hwid $账号或角色名 $封禁时长 $原因\r\n封禁该账号（或该角色所属账号）最近使用过的硬件：取 HWID.BanLookbackDays 天数内每种硬件码的最新一条。加引号的名字一律当角色名；不加引号的名字若既是账号名又是别的账号的角色名，则拒绝执行。登录和在线会话中，硬件码按 HWID.MatchThreshold 规则命中封禁的，会被拒绝登录或踢下线。\r\n$封禁时长：负数表示永久封禁，否则用时长写法，例如 "4d20h3s"。'),
('unban hwid', 3, '用法：.unban hwid $账号或角色名\r\n解除对该账号（或该角色所属账号）下达的硬件码封禁。加引号的名字一律当角色名；不加引号的名字若既是账号名又是别的账号的角色名，则拒绝执行。');
-- End By leewheel
