-- 2026-12-30 合并上游：新增生物模板的 creature_template_locale 中文名
-- 1) 9560100 Water Spray（阿科兰神庙「阿科洛克之怒」下方水面特效生物）
-- 2) 107789/207789、108156/208156：沙怒智障者 / 安图苏尔的仆从 的英雄、史诗副本复制模板
--    （zzzz_rev_20261228_10_low_level_dungeon_boss_melee 用 creature_template 复制的副本，原模板有 zhCN 语言行，副本没有）
-- 只写 zhCN 语言行，不动英文原文；先删后插，幂等
-- 文件名以 zzzz_ 开头，确保排在同日 zzzz_rev_ 英文源文件之后执行
-- By leewheel 20261230

DELETE FROM `creature_template_locale` WHERE `entry` IN (9560100, 107789, 108156, 207789, 208156) AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(9560100, 'zhCN', '水花', NULL, 12340),
(107789, 'zhCN', '沙怒智障者', NULL, 12340),
(108156, 'zhCN', '安图苏尔的仆从', NULL, 12340),
(207789, 'zhCN', '沙怒智障者', NULL, 12340),
(208156, 'zhCN', '安图苏尔的仆从', NULL, 12340);

-- End By leewheel
