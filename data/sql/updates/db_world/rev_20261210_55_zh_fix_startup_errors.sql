-- 修复今日（2026-12-10）新引入的三处启动报错，全部幂等，可重复执行。
-- By leewheel 20261210
-- End By leewheel
--
-- 一、Grumpus（499455）的显示模型 49166 在 `creature_model_info` 里没有记录，
--     启动时核心报 "No model data exist for `CreatureDisplayID` = 49166"，
--     并且 GetCreatureModelRandomGender 取不到 minfo，出生时的碰撞半径与战斗距离都退回默认值。
--     该模型（CreatureModelData 5848）的碰撞宽高 0.6111 / 2.031 与同族的 48819（Minion of Grumpus）
--     完全一致，直接按它补一条。
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`,
    `DisplayID_Other_Gender`) VALUES
(49166, 0.6111, 2.031, 2, 0)
ON DUPLICATE KEY UPDATE `BoundingRadius` = VALUES(`BoundingRadius`), `CombatReach` = VALUES(`CombatReach`),
    `Gender` = VALUES(`Gender`), `DisplayID_Other_Gender` = VALUES(`DisplayID_Other_Gender`);

-- 二、四个「索格利姆的伤口」线索物件（2302012-2302015）在 `gameobject_template` 里标了
--     AIName = 'SmartGameObjectAI'，但 `smart_scripts` 里一条都没有，启动时核心报
--     "Gameobject entry (2302012) has SmartGameobjectAI enabled but no SmartAI entries"。
--     补法与既有的同类线索（2300672 Smashed Barrel / 2300677 Pickaxe）完全一致：
--     On Gossip Hello 直接给一条 Quest Credit，计数目标就是任务 175190 要求的隐藏计数怪
--     165516「[KC] Clue inspected」。
--     说明：这四个物件的 ScriptName 已经是 go_coa_thaurgrims_wound_clue，
--     SelectGameObjectAI 是「ScriptName 优先、AIName 兜底」，所以游戏内实际行为仍由那个
--     C++ 脚本（带 PersonalCredit）负责；这条 SmartAI 只是让加载期校验有据可查、启动不再报警，
--     万一哪天 ScriptName 缺位，它也能把计数补上，语义与行为都不冲突。
--     注意 action_type 不能写 0：SmartAIMgr::IsEventValid 把 0 判为 invalid action 并跳过，
--     那会让物件依旧「没有 SmartAI 条目」，报错一字不消（第一版就是这么漏的）。
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (2302012, 2302013, 2302014, 2302015) AND `source_type` = 1;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`,
    `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`,
    `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`,
    `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`,
    `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(2302012, 1, 0, 0, 64, 0, 100, 0, 1, 0, 0, 0, 0, 0, 33, 165516, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0,
    'Guild Orders - On Gossip Hello - Quest Credit 165516'),
(2302013, 1, 0, 0, 64, 0, 100, 0, 1, 0, 0, 0, 0, 0, 33, 165516, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0,
    'Shadowburn Ledger - On Gossip Hello - Quest Credit 165516'),
(2302014, 1, 0, 0, 64, 0, 100, 0, 1, 0, 0, 0, 0, 0, 33, 165516, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0,
    'Dun Kazad Shipment - On Gossip Hello - Quest Credit 165516'),
(2302015, 1, 0, 0, 64, 0, 100, 0, 1, 0, 0, 0, 0, 0, 33, 165516, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0,
    'Thane''s Seal - On Gossip Hello - Quest Credit 165516');

-- 三、数九寒冬两个任务 200169 / 500000 的 Flags 带每日任务位（0x1000），
--     但 `quest_template_addon` 里根本没有这两条记录，启动时核心报
--     "Daily Quest 200169 not marked as repeatable in `SpecialFlags`, added."
--     全库每日任务在 addon 里一律写 SpecialFlags = 1（可重复），这里补齐。
DELETE FROM `quest_template_addon` WHERE `ID` IN (200169, 500000);
INSERT INTO `quest_template_addon` (`ID`, `MaxLevel`, `AllowableClasses`, `SourceSpellID`, `PrevQuestID`,
    `NextQuestID`, `ExclusiveGroup`, `BreadcrumbForQuestId`, `RewardMailTemplateID`, `RewardMailDelay`,
    `RequiredSkillID`, `RequiredSkillPoints`, `RequiredMinRepFaction`, `RequiredMaxRepFaction`, `RequiredMinRepValue`,
    `RequiredMaxRepValue`, `ProvidedItemCount`, `SpecialFlags`) VALUES
(200169, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
(500000, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
-- End By leewheel
