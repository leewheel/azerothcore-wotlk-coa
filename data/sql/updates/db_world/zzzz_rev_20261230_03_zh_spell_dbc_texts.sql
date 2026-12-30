-- 2026-12-30 合并上游：4 条新增自定义法术的 spell_dbc 中文槽（Name / Description / AuraDescription）
-- 英文由 z_rev_20261228_04、z_rev_20261229_01、zzzz_rev_20261228_10(glutton)、zzzz_rev_20261228_20(arugal) 写入
-- 只写 zhCN 槽，绝不动 enUS；按主键 UPDATE，幂等
-- 文件名以 zzzz_ 开头，确保排在同日 z_rev_ / zzzz_rev_ 英文源文件之后执行
-- By leewheel 20261230

-- 707099 活魂护甲（死神「黑暗灵魂」联动增益）
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '活魂护甲', `Description_Lang_zhCN` = '满血时受到的治疗会提高你的生命值上限。' WHERE `ID` = 707099;

-- 707135 灵魂夺取者（死神「灵魂夺取者」触发增益：敌人攻击未命中）
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '灵魂夺取者', `AuraDescription_Lang_zhCN` = '灵魂被收割的异感使敌人的攻击无法命中你。' WHERE `ID` = 707135;

-- 9985462 虚空链接（大法师阿鲁高：随机链接一名敌人分摊伤害）
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '虚空链接', `Description_Lang_zhCN` = '将大法师阿鲁高与一名随机敌人链接 5 秒。被链接的敌人会承受阿鲁高所受全部伤害的 30%。', `AuraDescription_Lang_zhCN` = '与大法师阿鲁高链接。你承受他所受伤害的 30%。' WHERE `ID` = 9985462;

-- 9985463 喷吐胀气（暴食者的地面区域标记）
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '喷吐胀气', `Description_Lang_zhCN` = '标记喷吐胀气的区域。' WHERE `ID` = 9985463;

-- End By leewheel
