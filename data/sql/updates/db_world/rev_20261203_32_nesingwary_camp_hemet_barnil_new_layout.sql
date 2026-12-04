-- By leewheel 20261204
-- 修复：小赫米特·奈辛瓦里（532）与巴尼尔·石罐（531）移到重建后的奈辛瓦里营地新位置
-- （patch-WB1.MPQ）；坐标对应客户端 QuestSuperTrack 交付点 SuperTrack 695（任务 194-197、208、
-- 583、5762、5763）与 1260（任务 338-342）。朝向保持不变。带原位置范围保护。
-- End By leewheel
UPDATE `creature` SET `position_x` = -11646.30, `position_y` = -44.67, `position_z` = 11.02
WHERE `guid` = 532 AND `id` = 715 AND `position_x` BETWEEN -11629.1 AND -11628.1 AND `position_y` BETWEEN -55.1 AND -54.0;
UPDATE `creature` SET `position_x` = -11637.20, `position_y` = -67.17, `position_z` = 11.26
WHERE `guid` = 531 AND `id` = 716 AND `position_x` BETWEEN -11617.2 AND -11616.2 AND `position_y` BETWEEN -55.4 AND -54.3;
