-- By leewheel 20261223
-- 合并上游 150 个提交后，为 spell_dbc 补齐中文槽（Name_Lang_zhCN / Description_Lang_zhCN / AuraDescription_Lang_zhCN）
-- 只写中文槽、不动英文列；按主键 UPDATE，幂等

UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '布谷鸟' WHERE `ID` = 84387;

UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '以泰坦能量冲击目标。4 秒后爆裂，造成 8302 点奥术伤害，由 6 码内所有敌人分摊。' WHERE `ID` = 9985002;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '8302 点奥术伤害，由 6 码内所有敌人分摊。' WHERE `ID` = 9985003;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '伊莫尔萨引导 15 秒，随后护盾爆裂，对全队造成 5332 点暗影伤害。奥术宝珠可降低该伤害。' WHERE `ID` = 9985314;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '伊莫尔萨的护盾爆裂，对全队造成 5332 点暗影伤害。' WHERE `ID` = 9985317;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '每秒对全队造成 737 点火焰伤害。' WHERE `ID` = 9985319;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '737 点火焰伤害。' WHERE `ID` = 9985320;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '碎地者',
    `Description_Lang_zhCN` = '莫尔达向两名玩家猛砸地面。冲击波沿每条直线扩散，对命中的所有人造成 2437 点物理伤害。'
WHERE `ID` = 9985329;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '碎地者',
    `Description_Lang_zhCN` = '地面即将在此处裂开。'
WHERE `ID` = 9985330;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '芬古斯抓住一名玩家并将其掷向另一名玩家。落地造成 10359 点伤害，由 5 码内所有人分摊。' WHERE `ID` = 9985350;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '10359 点伤害，由 5 码内所有人分摊。' WHERE `ID` = 9985353;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '刽子手践踏玩家，造成 6640 点物理伤害。' WHERE `ID` = 9985356;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '向所有人投掷暗影箭，造成 1700 点暗影伤害。' WHERE `ID` = 9985194;

UPDATE `spell_dbc` SET
    `Description_Lang_zhCN` = '瓦蕾萨拉从每一次命中中汲取力量。与她接触会提升她的饥渴；不让她接触则会使其消退。',
    `AuraDescription_Lang_zhCN` = '瓦蕾萨拉命中时饥渴上升，无法接触目标时饥渴下降。'
WHERE `ID` = 1004200;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '瓦蕾萨拉撕裂目标，造成 400 点物理伤害。' WHERE `ID` = 1004210;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '瓦蕾萨拉猛扑向猎物。' WHERE `ID` = 1004220;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '瓦蕾萨拉扑落在猎物身上，造成 600 点物理伤害。' WHERE `ID` = 1004221;
UPDATE `spell_dbc` SET
    `Description_Lang_zhCN` = '瓦蕾萨拉正在猎杀你。',
    `AuraDescription_Lang_zhCN` = '瓦蕾萨拉正在猎杀你。'
WHERE `ID` = 1004230;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '瓦蕾萨拉横扫周围地面，击退所有敌人。' WHERE `ID` = 1004240;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '瓦蕾萨拉被逼入绝境，拼死反扑。' WHERE `ID` = 1004250;

UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '泰坦过载',
    `Description_Lang_zhCN` = '标记 6 码内所有人分摊的爆裂。',
    `AuraDescription_Lang_zhCN` = '6 码内盟友共同分摊爆裂。'
WHERE `ID` = 9985425;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '穿透独奏',
    `Description_Lang_zhCN` = '标记 4 码内所有人分摊的音波。',
    `AuraDescription_Lang_zhCN` = '4 码内盟友共同分摊音波。'
WHERE `ID` = 9985426;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '督军处决',
    `Description_Lang_zhCN` = '标记 5 码内所有人分摊的冲击。',
    `AuraDescription_Lang_zhCN` = '5 码内盟友共同分摊冲击。'
WHERE `ID` = 9985427;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '致命伏击',
    `Description_Lang_zhCN` = '标记 5 码内所有人分摊的伏击。',
    `AuraDescription_Lang_zhCN` = '5 码内盟友共同分摊伏击。'
WHERE `ID` = 9985428;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '食人魔投掷',
    `Description_Lang_zhCN` = '标记 5 码内所有人分摊的落点。',
    `AuraDescription_Lang_zhCN` = '5 码内盟友共同分摊落点。'
WHERE `ID` = 9985429;
UPDATE `spell_dbc` SET
    `Name_Lang_zhCN` = '地震咆哮',
    `Description_Lang_zhCN` = '标记贝亚尔加尔附近所有人分摊的咆哮。',
    `AuraDescription_Lang_zhCN` = '贝亚尔加尔附近的盟友共同分摊咆哮。'
WHERE `ID` = 9985430;
-- End By leewheel
