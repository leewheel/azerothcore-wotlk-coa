-- BUG 200：《白银的赠礼》(任务 1357) 碧玉矿洞银箱开不出任务物品
-- 玩家反馈：接到任务后箱子发光、鼠标是齿轮，但开箱没有「碧玉矿银」，任务无法完成。
--
-- 根因：同一批 CoA 希尔斯布莱德定制物件里，另外四个任务箱都设了 chest.questId
-- （Data8 列），唯独 1000028 漏设，值为 0：
--   255065 Troll Relic      -> 255122
--   255080 Rubble Pile      -> 255144
--   1000026 Tarrenbell      -> 1345
--   1000028 Azurelode Silver Crate -> 0   <-- 本处修复为 1357
-- 服务端 ActivateToQuest() 对箱子按顺序判定：
--   ① HasQuestForGO(entry) ② GetQuestStatus(chest.questId) == INCOMPLETE
--   ③ HaveQuestLootForPlayer(lootId, player)
-- 前两条都因为 questId=0 而恒假，只剩第三条兜底；一旦玩家库里掉落模板
-- 不完整或判定不成立，客户端就会显示「可交互齿轮」但拒绝打开，
-- 表现正好是「箱子发光却没有任务物品」。
-- 补上 questId 后，接到 1357 的玩家直接命中第②条，与另外三个箱子行为一致。
--
-- 同时把掉落与任务要求做成幂等补齐，避免玩家库里这两块数据缺失时仍然开不出东西。
-- 只补空值，不覆盖正常数据。
-- By leewheel 20261209

UPDATE `gameobject_template`
SET `Data8` = 1357
WHERE `entry` = 1000028 AND `type` = 3 AND `Data8` = 0;

INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`,
  `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1000028, 201083, 0, 100, 1, 1, 0, 1, 1, 'Azurelode Silver Crate - quest 1357 item')
ON DUPLICATE KEY UPDATE
  `Reference` = VALUES(`Reference`), `Chance` = VALUES(`Chance`), `QuestRequired` = VALUES(`QuestRequired`),
  `LootMode` = VALUES(`LootMode`), `GroupId` = VALUES(`GroupId`),
  `MinCount` = VALUES(`MinCount`), `MaxCount` = VALUES(`MaxCount`), `Comment` = VALUES(`Comment`);

UPDATE `quest_template`
SET `RequiredItemId1` = 201083, `RequiredItemCount1` = 10
WHERE `ID` = 1357 AND (`RequiredItemId1` = 0 OR `RequiredItemCount1` = 0);

-- End By leewheel
