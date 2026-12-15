-- 地狱祭坛道具（gameobject 255024）中文名补全
-- 上游 rev_20261214_15797_hellish_altar_prop.sql 只写了英文 name，按规则不改上游 SQL 原文，
-- 另建本文件写 gameobject_template_locale（zhCN）。
-- 幂等：先删后插。
-- By leewheel 2026年12月15日

DELETE FROM `gameobject_template_locale` WHERE `entry` = 255024 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(255024, 'zhCN', '地狱祭坛道具', '', 0);

-- End By leewheel
