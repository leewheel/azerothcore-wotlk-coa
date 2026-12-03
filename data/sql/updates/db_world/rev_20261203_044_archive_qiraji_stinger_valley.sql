-- 2026-12-03 归档：奇拉吉钉刺从试炼谷移除。
-- 来源：原 rev_20261201_10_worldforged_qiraji_stinger_valley_of_trials.sql（一直留在 pending_db_world 未归档）。
--
-- 背景：奇拉吉钉刺（物品 515380，52 级）原本刷在试炼谷——一个 1-10 级新手区。
-- 它的那个刷点（guid 6942050）先移除，等确定实际位置再加回；安戈洛环形山的刷点（6942049）保留。
--
-- By leewheel 20261203

DELETE FROM `gameobject` WHERE `guid` = 6942050 AND `id` = 95938 AND `map` = 1;

-- End By leewheel
