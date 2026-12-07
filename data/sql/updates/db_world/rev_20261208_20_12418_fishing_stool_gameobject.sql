-- #12418: spell 809367 (Fishing Stool Kit 808966) summons gameobject 1190362, which was missing, so nothing appeared.
-- Values from the AscensionDB client capture of 2026-09-04 (conquest-of-azeroth), approved by the maintainer on 2026-12-07.
--
-- By leewheel 2026年12月8日 上游这份数据把 Data0 写成 1（type 10 = GOOBER 的 Data0 是 lockId），
-- 但本服 ClientData 的 Lock.dbc 里根本没有 id 1，世界服启动会报
--   "Gameobject (Entry: 1190362 GoType: 10) have data0=0 but lock (Id: 0) not found."
-- 并让 Errors.log 不为空、门禁不过。该凳子只是摆件，不需要开锁条件：
-- 库里 768 个 GOOBER 的 Data0 都是 0，其余用的都是真实锁 id，没有任何一条用 1。
-- 故此处改为 0。
INSERT INTO `gameobject_template` (`entry`, `type`, `displayId`, `name`, `IconName`, `castBarCaption`, `unk1`, `size`, `Data0`, `Data10`) VALUES (
    1190362, 10, 138, 'Fishing Stool', '', '', '', 1, 0, 809368)
ON DUPLICATE KEY UPDATE
    `type` = VALUES(`type`), `displayId` = VALUES(`displayId`), `name` = VALUES(`name`), `size` = VALUES(`size`),
    `Data0` = VALUES(`Data0`), `Data10` = VALUES(`Data10`);
-- End By leewheel
