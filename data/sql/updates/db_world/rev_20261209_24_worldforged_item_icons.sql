-- By leewheel 20261207
-- 修复世界铸造拾取物 90636 / 90637 没有图标。
-- 根因：这两个物品引用的 displayid（80425 / 80424）在客户端 ItemDisplayInfo.dbc 里
--       是占位空行——模型名与图标字段全为空（母本 patch-M 里就是这样，不是本次汉化改坏）。
--       整段 80415~80435 都没有图标字段，所以物品在背包/地上都显示成空白图标。
-- 修法：把这两个物品的 displayid 指向图标有效的现成 displayid：
--       90636 Essence of Hatred -> 3419（Spell_Shadow_SoulGem，暗影灵魂宝石）
--       90637 Splinter of Hate  -> 4126（INV_Misc_Gem_Amethyst_02，紫水晶碎片）
--       两个图标在客户端 patch-I.MPQ 里确认存在；这两个 item 没有独立 3D 模型需求，
--       换 displayid 只影响图标，不改变物品本身。
-- WHERE 同时限定旧 displayid，重复执行不会改动任何行。

UPDATE item_template SET displayid = 3419
WHERE entry = 90636 AND displayid = 80425;

UPDATE item_template SET displayid = 4126
WHERE entry = 90637 AND displayid = 80424;
-- End By leewheel
