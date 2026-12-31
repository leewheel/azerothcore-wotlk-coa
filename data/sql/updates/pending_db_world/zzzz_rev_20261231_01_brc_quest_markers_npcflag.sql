-- By leewheel 20261231
-- 修复：BRC 四个任务标记 NPC（49526/49529/49530/49531）改为 npc_coa_area_quest_offer 脚本接单后，
-- creature_template.npcflag 为 0，核心 LoadCreatureQuestStarters 校验
-- 「creature_queststarter 有任务但 npcflag 不含 UNIT_NPC_FLAG_QUESTGIVER」报 ERROR（上游 69d90715b6 固有缺陷）。
-- 处理：补 UNIT_NPC_FLAG_QUESTGIVER(0x2) 标志，消除 ERROR；
-- 脚本主动弹窗接单逻辑不受影响（hasQuest 走 creature_queststarter 关系），客户端也能正常显示任务标记。
-- End By leewheel

UPDATE `creature_template` SET `npcflag` = `npcflag` | 2 WHERE `entry` IN (49526, 49529, 49530, 49531);

-- End By leewheel
