-- 2026-12-03 归档：召唤地狱火书籍限定术士职业。
--
-- 来源：原 rev_20261201_02_summon_inferno_books_warlock_only.sql（一直留在 pending_db_world 未归档）。
-- 内容按原文搬入，未改动数值。
--
-- 背景：「召唤地狱火」是术士本职业法术 1122。两本书通过 55884（学习）+1122 传授它：
--   9214（地狱火魔典）在世界数据里 AllowableClass = -1280，相当于放行 12 号以后的职业，即所有 COA 职业；
--   1000437（恶魔学识典籍：地狱火）AllowableClass = -1，全职业可用。
--   Player::CanUseItem 只检查 AllowableClass，因此任何 COA 职业都能学会。
--   按原作者裁定：仅限术士。256 是 9 号职业（术士）的职业掩码。
--
-- By leewheel 20261203

UPDATE `item_template` SET `AllowableClass` = 256 WHERE `entry` IN (9214, 1000437);

-- End By leewheel
