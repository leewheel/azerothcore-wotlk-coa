-- 2026.12.02 希尔斯布莱德：天青石矿石（355224）补采集来源
--
-- 玩家反馈：任务 255141《Stone for Southshore》要求 15 块天青石矿石，但既采不到也拾不到。
-- 全库核查结论（By leewheel 20261202）：
--   1. creature_loot_template / gameobject_loot_template / reference_loot_template /
--      item_loot_template / spell_loot_template / skinning_loot_template /
--      prospecting_loot_template —— 全部 11 张掉落表里，355224 只有 creature_loot_template
--      的 Entry=2269（希尔斯布莱德矿工）一条，Chance 75。
--   2. 矿工 2269 的 faction 是 123（南海镇友方），联盟玩家打不了；阿祖莱矿洞里另有 15 个
--      Hillsbrad Attacker（41756，faction 68），部落玩家在洞里无法安心清矿工。
--   3. 阿祖莱矿洞里现有的可采矿脉只有 Tin Vein(103711) / Silver Vein(105569) / Copper Vein(1731)，
--      掉落表里没有任何天青石。
--   => 玩家看到的矿脉点不出天青石，看到的矿工又打不了，任务卡死。
--
-- 本文件的做法：不改动原任务的要求条目，只补上「采集」这条真正可行的来源。
--   新矿脉模板 255090 "Azurite Deposit"，参数完全照抄 Silver Vein(1733)：
--     type=3(CHEST) / displayId=314(银矿脉模型) / size=0.5 / Data0=40(Silver Vein 采集锁,
--     Lock.dbc 里 Type=2 要求采矿技能) / Data1=255090(独立掉落表) / Data2~4=0/1/1
--   掉落表 255090：天青石矿石 100%、QuestRequired=1（只对已接 255141 的玩家可见），
--     另按银矿脉惯例附 5% 小宝石，使矿脉不会只产出任务物品。
--   刷点 8 个，全部取阿祖莱矿洞里现有银矿脉的实测坐标（2026_09_23_05 那批），保证站得住脚。
--   重生 300 秒，与矿工刷点一致，避免与矿工的节奏错位。
--
-- 注意：Data3(consumable)=0 是矿脉的通用设置（原版铜/锡/银矿脉都是 0），
--   这样玩家可以只取任务物品、留着小宝石不捡，不至于因为背包满而漏掉任务进度。

-- By leewheel 20261202

DELETE FROM `gameobject_loot_template` WHERE `Entry` = 255090;
INSERT INTO `gameobject_loot_template`
(`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(255090, 355224, 0, 100, 1, 1, 0, 1, 3, 'Azurite Deposit - quest 255141 item'),
(255090, 1206, 0, 5, 0, 1, 0, 1, 1, 'Azurite Deposit - Moss Agate'),
(255090, 1210, 0, 5, 0, 1, 0, 1, 1, 'Azurite Deposit - Shadowgem'),
(255090, 1705, 0, 5, 0, 1, 0, 1, 1, 'Azurite Deposit - Lesser Moonstone');

DELETE FROM `gameobject_template` WHERE `Entry` = 255090;
INSERT INTO `gameobject_template`
(`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`,
 `Data0`, `Data1`, `Data2`, `Data3`, `Data4`, `Data5`, `Data6`, `Data7`, `Data8`, `Data9`, `Data10`,
 `Data11`, `Data12`, `Data13`, `Data14`, `Data15`, `Data16`, `Data17`, `Data18`, `Data19`, `Data20`,
 `Data21`, `Data22`, `Data23`, `AIName`, `ScriptName`, `VerifiedBuild`) VALUES (255090, 3, 314, 'Azurite Deposit', '', '', '', 0.5,
 40, 255090, 0, 1, 1, 0, 0, 0, 0, 0,
 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
 0, 0, 0, 0, '', '', 0);

-- 中文名必须落 gameobject_template_locale：gameobject_template.name 是 enUS 槽，
-- 服务端下发玩家看到的名称优先取 locale 表，只改 name 玩家看到的还是英文。
-- By leewheel 20261202
DELETE FROM `gameobject_template_locale` WHERE `entry` = 255090;
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(255090, 'zhCN', '天青石矿脉', '', 0);
-- End By leewheel

-- End By leewheel

DELETE FROM `gameobject` WHERE `guid` BETWEEN 9001700 AND 9001707;
INSERT INTO `gameobject`
(`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`,
 `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`,
 `ScriptName`, `VerifiedBuild`, `Comment`) VALUES
(9001700, 255090, 0, 267, 0, 1, 1, -825.319, 183.787, 22.0279, 0.628317, 0, 0, 0.309016, 0.951057, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, upper level)'),
(9001701, 255090, 0, 267, 0, 1, 1, -819.406, 157.641, 17.9377, 1.39626, 0, 0, 0.642787, 0.766045, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, upper level)'),
(9001702, 255090, 0, 267, 0, 1, 1, -772.421, 158.365, 21.1145, 5.41052, 0, 0, 0.422618, -0.906308, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, upper level)'),
(9001703, 255090, 0, 267, 0, 1, 1, -772.392, 120.247, 17.784, 5.77704, 0, 0, 0.25038, -0.968148, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, middle level)'),
(9001704, 255090, 0, 267, 0, 1, 1, -791.245, 147.029, 4.00136, 5.41052, 0, 0, 0.422618, -0.906308, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, lower level)'),
(9001705, 255090, 0, 267, 0, 1, 1, -816.58, 164.147, 4.45748, 4.31097, 0, 0, 0.833885, -0.551938, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, lower level)'),
(9001706, 255090, 0, 267, 0, 1, 1, -802.309, 104.239, 8.29598, 0.872664, 0, 0, 0.422618, 0.906308, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, lower level)'),
(9001707, 255090, 0, 267, 0, 1, 1, -814.69, 61.7938, 7.22033, 3.76991, 0, 0, 0.951056, -0.309017, 300, 100, 1, '', 0, 'Azurite Deposit - quest 255141 ore (Azurelode Mine, lower level)');

-- End By leewheel
