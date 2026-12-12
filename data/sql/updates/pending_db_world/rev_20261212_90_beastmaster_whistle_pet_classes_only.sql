-- By leewheel 20261212
-- 驯兽大师的哨子（Beastmaster's Whistle）只掉给带宠物的职业。
-- 玩家反馈：树林蜘蛛哨子 79495 掉给了没有宠物的职业，捡起来用不了，白占一个包位。
-- 这一族共 1000+ 个哨子（name LIKE 'Beastmaster''s Whistle:%'），物品本身 AllowableClass = -1；
-- 但同系列的「驯兽大师的长矛」（875703）AllowableClass = 4（猎人），说明这一族本来就有职业归属，
-- 哨子只是当年批量生成时漏了限制。
-- 判据：CONDITION_CLASS（15）在本服是按职业掩码比较的（ConditionMgr.cpp：unit->getClassMask() & ConditionValue1），
--       所以一条条件就能覆盖多个职业。
-- 掩码 = 猎人(3) | 术士(9) | 死亡骑士(6) | 死灵法师(23)
--      = 4 | 256 | 32 | 4194304 = 4194596
-- 说明：哨子是用来给宠物收集外观的，只有能带宠物的职业才用得上；其余职业掉了也只能扔。
-- 幂等：先删本批条件，再按掉落表重建；重复执行结果一致。
-- End By leewheel

DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 1
  AND `ConditionTypeOrReference` = 15
  AND `Comment` = 'Beastmaster Whistle: pet classes only';

INSERT INTO `conditions`
    (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`,
     `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`,
     `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`)
SELECT 1, clt.`Entry`, clt.`Item`, 0, 0, 15, 0, 4194596, 0, 0, 0, 0, 0, '',
       'Beastmaster Whistle: pet classes only'
FROM `creature_loot_template` clt
JOIN `item_template` it ON it.`entry` = clt.`Item`
WHERE it.`name` LIKE 'Beastmaster''s Whistle:%';
