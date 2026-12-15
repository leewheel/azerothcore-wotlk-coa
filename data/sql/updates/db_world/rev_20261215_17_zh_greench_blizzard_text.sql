-- By leewheel 20261215
-- 上游 ec1b823cfc 把格林奇「暴风雪」（9426016）的说明改成了
--   「Ice falls from the sky over the area, dealing $s1% of maximum health as Frost damage
--    every $t1 sec to enemies within 8 yards.」
-- 并新增了 ToolTip「Taking $s1% of maximum health as Frost damage every $t1 sec.」。
-- 本服中文说明仍是旧版（「冰块从天而降，覆盖整片区域。」），与实际效果对不上，
-- 且 ToolTip 中文列为空。这里只补中文（DescriptionChs / ToolTipChs），英文原文不动。
-- 占位符 $s1 / $t1 原样保留，客户端会按实际数值替换；幂等：按主键 UPDATE。
UPDATE `coa_client_spell_description`
SET `DescriptionChs` = '冰块从天而降，覆盖整片区域，每 $t1 秒对 8 码内的敌人造成其最大生命值 $s1% 的冰霜伤害。',
    `ToolTipChs`     = '每 $t1 秒损失最大生命值 $s1% 的冰霜伤害。'
WHERE `ID` = 9426016;
-- End By leewheel
