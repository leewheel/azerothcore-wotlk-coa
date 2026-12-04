-- 修复：任务「迈出第一步」（500007）的友善小牛
-- 长老雷蹄（764578）与幼年雷暴兽（764666）原来用中立占位阵营 7，
-- 玩家可以攻击并杀死它们；幼兽还按成年体型显示。
-- 阵营改为对所有玩家友善的 35，体型缩放改为 0.5（客户端的小型红色雷蜥模型）。
-- 长老朝向改向身边牛棚外侧。
--
-- By leewheel 20261204

UPDATE `creature_template` SET `faction` = 35 WHERE `entry` IN (764578, 764666);
UPDATE `creature_template_model` SET `DisplayScale` = 0.5 WHERE `CreatureID` = 764666 AND `Idx` = 0;
UPDATE `creature` SET `orientation` = 1.813 WHERE `guid` = 9012572 AND `id` = 764578;

-- End By leewheel
