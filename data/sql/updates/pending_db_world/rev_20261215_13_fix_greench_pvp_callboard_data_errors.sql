-- By leewheel 20261215
-- 修复 2026.12.15 更新包带入的数据错误（worldserver 启动 Errors.log 26 条）：
--   一、冬幕节绿皮怪 2 件物品 item_template.Material 与 item_dbc.Material 不一致（4 vs -1）；
--   二、绿皮怪事件 5 个 CreatureDisplayID 缺 creature_model_info（有 display 无模型数据）；
--   三、PvP 召集板 9 个 credit 触发器生物只有 creature_template 没有 creature_template_model；
--   四、PvP 召集板 9 个任务只有 quest_template 没有 quest_template_addon.SpecialFlags=1。
-- 只补数据，不改上游 SQL 原文；全部幂等（先判存在再插入 / 用 REPLACE）。
-- End By leewheel

-- 一、物品 Material：以 item_dbc 为准（客户端 DBC 值为 -1），把 item_template 对齐
-- 上游 rev_20261209_00_winter_veil_greench.sql 里 item_template 写 4、item_dbc 写 -1，两者矛盾
UPDATE `item_template` SET `Material` = -1 WHERE `entry` IN (9426000, 9426001) AND `Material` <> -1;

-- 二、补 creature_model_info（参数取客户端 CreatureDisplayInfo / CreatureModelData 对应模型的碰撞体）
-- 126530 -> ModelID 100474 (CollisionWidth 0.6944 / CollisionHeight 1.3890) 可憎的绿皮怪
--  49278 -> ModelID 5368   (0.6111 / 2.0313) 地精炸弹机器人
--  38562 -> ModelID 3974   (0.6725 / 0.4199) 包裹的礼物
-- 406600 -> ModelID 406600 (0.0000 / 0.0000) 礼物炸弹（引擎在 CombatReach<0.1 时会用默认值兜底）
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`, `VerifiedBuild`)
SELECT `d`.`DisplayID`, `d`.`BoundingRadius`, `d`.`CombatReach`, 0, 0, 0
FROM (
    SELECT 126530 AS `DisplayID`, 0.6944 AS `BoundingRadius`, 1.3890 AS `CombatReach`
    UNION ALL SELECT 49278, 0.6111, 2.0313
    UNION ALL SELECT 38562, 0.6725, 0.4199
    UNION ALL SELECT 406600, 0.3000, 1.5000
) AS `d`
LEFT JOIN `creature_model_info` `i` ON `i`.`DisplayID` = `d`.`DisplayID`
WHERE `i`.`DisplayID` IS NULL;

-- 二之补：9426016「Present Bomb Ring」上游指向 display 9426001，而该 display 在客户端
-- CreatureDisplayInfo.dbc 里并不存在（是上游自造的空壳），只会触发「无模型数据」错误。
-- 它是施放暴风雪的纯触发器（unit_flags 33554434，无 ScriptName），改用标准隐形模型 11686。
UPDATE `creature_template_model` SET `CreatureDisplayID` = 11686
WHERE `CreatureID` = 9426016 AND `CreatureDisplayID` = 9426001;

-- 原 display 9426001 已无人引用，清掉它的空壳模型行，避免继续占用未知 display
DELETE FROM `creature_model_info` WHERE `DisplayID` = 9426001;

-- 三、补 PvP 召集板 credit 触发器的模型行（统一用隐形触发器模型 11686 / ModelID 1731）
INSERT INTO `creature_template_model` (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
SELECT `c`.`entry`, 0, 11686, 1, 1, 0
FROM `creature_template` `c`
LEFT JOIN `creature_template_model` `m` ON `m`.`CreatureID` = `c`.`entry`
WHERE `c`.`entry` IN (80417, 80418, 101002, 101003, 101004, 101005, 101006, 890002, 890003)
  AND `m`.`CreatureID` IS NULL;

-- 四、补 PvP 召集板日常 / 周常任务的可重复标记（SpecialFlags=1 即 QUEST_SPECIAL_FLAGS_REPEATABLE）
INSERT INTO `quest_template_addon` (`ID`, `SpecialFlags`)
SELECT `q`.`ID`, 1
FROM `quest_template` `q`
LEFT JOIN `quest_template_addon` `a` ON `a`.`ID` = `q`.`ID`
WHERE `q`.`ID` IN (101100, 101101, 101102, 101103, 101104, 865000, 865001, 865003, 866001)
  AND `a`.`ID` IS NULL;

-- 已有 addon 行但 SpecialFlags 未置位的，补上可重复位
UPDATE `quest_template_addon`
SET `SpecialFlags` = `SpecialFlags` | 1
WHERE `ID` IN (101100, 101101, 101102, 101103, 101104, 865000, 865001, 865003, 866001)
  AND (`SpecialFlags` & 1) = 0;

-- End By leewheel
