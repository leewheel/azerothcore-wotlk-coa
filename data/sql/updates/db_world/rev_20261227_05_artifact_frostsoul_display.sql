-- By leewheel 20261227 神器之魂 900001 换用裁剪版专用模型：
--   displayId 9301（映像大厅整场霜之哀伤光效）范围过大，覆盖整片山谷；
--   现改为 displayId 1081375（World\Custom\ArtifactForge\FrostSoul.mdx，裁剪后的剑体，飘带/粒子归零）。
--   GameObjectDisplayInfo.dbc（客户端 patch-ZZN.mpq 与服务端 ClientData）已同步加入 1081375 行。
-- End By leewheel

UPDATE `gameobject_template`
SET `displayId` = 1081375
WHERE `entry` = 900001;
