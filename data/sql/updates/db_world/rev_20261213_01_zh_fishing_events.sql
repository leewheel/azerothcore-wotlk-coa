-- By leewheel 2026年12月13日
-- 本次合并带入 4 条钓鱼事件功能，其中两处玩家可见的英文未汉化：
-- 1) .fishingevent force 命令帮助文本（command.help）是英文，GM 输入 .help 时看到；
-- 2) gameobject 1190362「Fishing Stool」缺 zhCN 名称，中文客户端鼠标悬停显示英文。
-- 按项目规则不改上游 SQL 原文，另建本文件覆盖。幂等：按 name / entry+locale 先删后插。

-- 1) 命令帮助改为中文
DELETE FROM `command` WHERE `name` = 'fishingevent force';
INSERT INTO `command` (`name`, `security`, `help`) VALUES
('fishingevent force', 2, '语法: .fishingevent force giant|hostile|pool #条目 [#持续时间秒] [#代币] [#符文]\n让你下一次开阔水域垂钓触发一次钓鱼事件。敌对生物与鱼池事件必须给出 #持续时间秒。\n#代币 与 #符文 设置奖励；两者都填时随机发放其中一种。');

-- 2) 钓鱼凳子补中文名（沿用既有 zhCN 名，不强改英文 enUS 列）
DELETE FROM `gameobject_template_locale` WHERE `entry` = 1190362 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(1190362, 'zhCN', '钓鱼凳', '', 0);

-- End By leewheel
