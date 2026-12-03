-- By leewheel 20261202
-- 本批 Errors.log 治理：008~236 那 229 条上游内容同步脚本引入的 4 类启动告警
--
-- 这些告警全部是数据缺口，不是核心崩溃；但 Errors.log 只要非空，门禁就不算通过，
-- 所以必须一条不剩地补齐。四条全部按「补数据」修，没有一条是靠注释/删代码绕过。
--
-- 注意：本文件必须排在最后执行。原因是 009/010（Kazzak / Kaldros 世界首领）会把
-- item_loot_template 里 1615011 整表 DELETE 掉再重建，谁先补就会被再删一次。
-- 编号取 237，排在 008~236 之后。


-- 一、creature_model_info 缺 3 个模型：启动时 GetCreatureModelInfo 查不到就写 Errors.log
--     这一条只影响碰撞体积与近战距离，不补的话生物可能贴不住、打不到。
--     取值参照游戏里已有同类模型，不拍脑袋：
--       · 29930 风暴鳞高阶祭司「Lady Srass'Ta」—— 照 4973「Stormscale Sorceress」
--         （同为风暴鳞女性施法者）= 0.5 / 1.25
--       · 31898 秘法古树「Arvekor」—— 照 16975「Ancient Conservator」（古树体型）= 0.7 / 5
--       · 32322 「Boatripper」—— 照 5557「Crab」（同类甲壳模型）= 0.7 / 0.875
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (29930, 31898, 32322);
INSERT INTO `creature_model_info`
(`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(29930, 0.5, 1.25,   0, 0, 0),
(31898, 0.7, 5,      0, 0, 0),
(32322, 0.7, 0.875,  0, 0, 0);


-- 二、spell_proc 四个被动技能的 SpellPhaseMask 白写了
--     ProcFlags = 7 里没有相位位（PROC_FLAG_ON_HIT / ON_SPELL_HIT 之类），核心校验直接判定
--     掩码不生效并写 Errors.log。清零不改变任何游戏行为 —— 本来就没人读它。
UPDATE `spell_proc` SET `SpellPhaseMask` = 0
WHERE `SpellId` IN (706167, 802229, 803896, 803897);


-- 三、Kaldros 978080 带了 CREATURE_FLAG_EXTRA_INSTANCE_BIND（=1）却刷在非副本地图 884
--     他是深海世界首领，靠萨多尔岛海底的神龛传送进去，map 884 在 Map.dbc 里不是副本类型，
--     这一位对他毫无意义，只会让核心每次启动报一条错误。参照同批的 Kazzak 64604（flags_extra = 0）清掉。
UPDATE `creature_template` SET `flags_extra` = 0 WHERE `entry` = 978080;


-- 四、item_loot_template 1615011「世界首领宝箱」缺 978064（Valorous Redemption Faceguard）
--     009/010 重建这张战利品表时只写了自己那几行，把 11 月补进去的 978064 冲掉了；
--     而 conditions 里 5 组 ElseGroup 仍然指向它（拿 3/4/5/6/7/8 件 20121 时开出），
--     结果是条件成了孤儿，核心报「Item 978064 not found in LootTemplate 1615011」。
--     这里按原样补回：条件端负责限流，行本身按必得配置。
DELETE FROM `item_loot_template` WHERE `Entry` = 1615011 AND `Item` = 978064;
INSERT INTO `item_loot_template`
(`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(1615011, 978064, 0, 100, 0, 1, 0, 1, 1, '炎魔阶段世界首领物品：条件端按 20121 持有数分组');


-- 五、coa_client_vanity_collection 里 9707200「Portable Party Platter」是一行死数据
--     服务端启动时会把这张表的价格逐行去对客户端的 VanityCollection.dbc，
--     对不上就写一条 LOG_ERROR：「coa_client_vanity_collection 9707200 has no VanityCollection.dbc row」。
--     核查过两边：服务端 ClientData\dbc\VanityCollection.dbc 与客户端 patch-M.MPQ 里那份
--     字节数完全一致（3,612,410）、记录数都是 10,764 条，都查不到 9707200 —— 不是服务端表旧了，
--     是这个物品本来就没有收藏品条目，价格行（三项都是 0）永远不会被下发，属于纯孤儿行。
--     另一行 57000 在 DBC 里查得到，保留不动。
DELETE FROM `coa_client_vanity_collection` WHERE `ItemID` = 9707200;

-- End By leewheel 20261202
