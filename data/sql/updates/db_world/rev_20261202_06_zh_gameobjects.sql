-- 2026.12.02 游戏物件（gameobject_template）中文名补全
--
-- 背景：全库 gameobject_template 共 23187 条，其中 14 条在 gameobject_template_locale 里没有 zhCN 行。
-- 这 14 条里有 5 条是原版占位垃圾（entry 21653-21656 名字为 "unk"、entry 183445 名字为 "0"），
-- 玩家在游戏里看不到，不需要翻译；剩下 9 条是玩家真正能看到的物件，本文件补齐。
-- entry 255090 是本次为 bug_158 新建的天青石矿脉（见 001 号文件），一并补上中文名。
--
-- 名字口径沿用客户端物件提示的写法，采矿类物件统一带上"矿脉"字样，方便玩家认路。

-- By leewheel 20261202

DELETE FROM `gameobject_template_locale` WHERE `locale` = 'zhCN' AND `entry` IN
(64601, 96086, 96087, 100626, 255090, 823035, 3242246, 9000150, 9900048);

INSERT INTO `gameobject_template_locale`
(`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES

(64601, 'zhCN', '甲虫之墙传送门', '', 0),
(96086, 'zhCN', '鸟巢道具', '', 0),
(96087, 'zhCN', '巨魔头骨道具', '', 0),
(100626, 'zhCN', '艾泽拉斯美食棋盘', '', 0),
(255090, 'zhCN', '天青石矿脉', '采矿中……', 0),
(823035, 'zhCN', '无人认领的财物', '拾取中……', 0),
(3242246, 'zhCN', '镐子', '', 0),
(9000150, 'zhCN', '恶魔裂隙：斯通纳德', '', 0),
(9900048, 'zhCN', '坐姿骷髅 01', '', 0);

-- End By leewheel
