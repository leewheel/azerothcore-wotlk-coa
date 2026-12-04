-- By leewheel 20261204
-- 修复：任务「他们的第一步」（500007，#13746 #13748 #14447）
-- 长者雷蹄（764578）与小雷头（764666）原本用中立的阵营 7，玩家可以攻击杀害它们，
-- 而且小牛按成年雷头的尺寸显示。改成对所有玩家友好的阵营 35（任务对所有种族开放），
-- 并把小牛缩放改成 0.5（客户端的小红雷兽模型 CreatureDisplayInfo 2194 / ThunderBeastSkinRed）。
--
-- 长者朝向旁边牛棚（patch-WB1 Kalimdor_36_37.adt）外侧：从棚中心 (-2936.58, -2150.56)
-- 指向他所在位置的方向。
-- End By leewheel
UPDATE `creature_template` SET `faction` = 35 WHERE `entry` IN (764578, 764666);
UPDATE `creature_template_model` SET `DisplayScale` = 0.5 WHERE `CreatureID` = 764666 AND `Idx` = 0;

-- The elder faces out from the TaurenHutD beside him (patch-WB1 Kalimdor_36_37.adt): the direction from the hut's
-- centre (-2936.58, -2150.56) through his spot.
UPDATE `creature` SET `orientation` = 1.813 WHERE `guid` = 9012572 AND `id` = 764578;
