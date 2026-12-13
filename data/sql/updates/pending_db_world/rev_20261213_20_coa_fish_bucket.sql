-- 鱼桶（自动钓鱼收纳桶）：自动钓鱼的渔获专用存放容器，2000 格。
-- 由 AutoFish 在自动钓鱼拾取时写入；玩家非战斗时可在任意地点召唤此 creature 取出。
-- 外观取 3.3.5a 原生木桶 displayId 4626（Barrel o' Fun / exploding barrel），
--   服务端与客户端 DBC 均存在，数据库已有 47 个生物使用，不会报 No model data。
--   原 41410 是潘达利亚模型，本客户端 DBC 不存在，已弃用。
-- 不发任何 spell：开启自动钓鱼时由服务端直接召唤到玩家身旁；学会钓鱼后另有
--   hot-patch 下发的客户端图标按钮可随时手动召唤，全程不占 spell.dbc。
-- entry 取 18：生产库实测 7~18 整段空白（19 才是 Benny Questgiver），不挤占 1100 万号段。
-- By leewheel 2026年12月13日

-- 主体 creature：友好、不可攻击、右键对话
DELETE FROM `creature_template` WHERE `entry` = 18;
INSERT INTO `creature_template` (`entry`, `name`, `subname`, `gossip_menu_id`, `minlevel`, `maxlevel`, `faction`,
    `npcflag`, `unit_class`, `unit_flags`, `unit_flags2`, `type`, `BaseAttackTime`, `RangeAttackTime`, `ScriptName`)
VALUES
(18, 'Fish Bucket', 'Auto Fishing Storage', 9997300, 1, 1, 35, 1, 1, 770, 32768, 10, 2000, 2000,
    'npc_coa_fish_bucket');

-- 木桶外观
DELETE FROM `creature_template_model` WHERE `CreatureID` = 18;
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`) VALUES
(18, 0, 4626, 1, 1);

-- 原地不动
DELETE FROM `creature_template_movement` WHERE `CreatureId` = 18;
INSERT INTO `creature_template_movement` (`CreatureId`, `Ground`, `Swim`, `Flight`, `Rooted`) VALUES
(18, 1, 0, 0, 1);

-- 对话文本
DELETE FROM `npc_text` WHERE `ID` = 9990700;
INSERT INTO `npc_text` (`ID`, `text0_0`, `text0_1`, `BroadcastTextID0`, `lang0`, `Probability0`, `VerifiedBuild`)
VALUES
(9990700,
    '这里只存放自动钓鱼的渔获，共 2000 格。手动钓上来的鱼不会进这里，你也不能把别的东西塞进来。',
    '这里只存放自动钓鱼的渔获，共 2000 格。手动钓上来的鱼不会进这里，你也不能把别的东西塞进来。',
    0, 0, 1, 0);

DELETE FROM `gossip_menu` WHERE `MenuID` = 9997300;
INSERT INTO `gossip_menu` (`MenuID`, `TextID`) VALUES (9997300, 9990700);

-- 中文名与标题
DELETE FROM `creature_template_locale` WHERE `entry` = 18 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(18, 'zhCN', '鱼桶', '自动钓鱼收纳', 0);

-- End By leewheel
