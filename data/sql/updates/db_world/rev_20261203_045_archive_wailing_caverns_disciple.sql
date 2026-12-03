-- 2026-12-03 归档：哀嚎洞穴纳拉雷克斯信徒不再消失。
-- 来源：原 rev_20261201_11_wailing_caverns_disciple_does_not_despawn.sql（一直留在 pending_db_world 未归档）。
--
-- 背景：纳拉雷克斯的信徒（3678）原本只为和他对话的那名玩家开始护送，一旦 120 码内没有队友就消失，
-- 导致吞噬者穆塔努斯再也召唤不出来。改为他独自走完这条路线。
--
-- By leewheel 20261203

UPDATE `smart_scripts` SET `target_type` = 1
WHERE `entryorguid` = 3678 AND `source_type` = 0 AND `id` IN (3, 39) AND `action_type` = 53;

-- End By leewheel
