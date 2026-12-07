-- By leewheel 20261207 修复 bug_180：丧钟镇房屋门口的世界铸造「护身符」卡在台阶下面
--   gameobject guid=6940742（id=515598，Ancient Sea-dweller Charm / 护身符）
--   发布库 3396 里它还停在旧坐标 1845.4 1614.3 95.621 —— 这个 Z 是地形高度（GroundZ），
--   而台阶上的地板高度是 97.27，所以物品实体陷进台阶下面，玩家看得见位置却捡不到。
--   生产库 3395 早在 2026_09_23_10 的迁移里就把它移到了藏宝海湾（-12827.1 433.6 -2.4149），
--   发布库没跟上那次迁移，才留下这个卡住的点。
--   这里按 3395 的正确值修正，并限定旧坐标：已经修过的库再执行也不会动，幂等。
UPDATE `gameobject`
SET `position_x` = -12827.1000, `position_y` = 433.6000, `position_z` = -2.4149
WHERE `guid` = 6940742
  AND `id` = 515598
  AND ABS(`position_x` - 1845.4000) < 0.01
  AND ABS(`position_y` - 1614.3000) < 0.01
  AND ABS(`position_z` - 95.6210) < 0.01;
-- End By leewheel
