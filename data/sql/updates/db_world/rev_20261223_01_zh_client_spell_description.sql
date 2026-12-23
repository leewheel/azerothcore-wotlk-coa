-- By leewheel 20261223
-- 合并上游 150 个提交后，为客户端法术说明表补齐中文列（DescriptionChs / ToolTipChs）
-- 只写中文列、不动上游英文列；按主键 UPDATE，幂等

UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?s805120|s92131|s680750[你在内心的挣扎中寻得了安宁。][|cffcfa6ff理智值|r达到 100 时，你将陷入|cffffffff完全疯狂|r！\r\n\r\n你的意识会本能地抵抗上古之神的影响，脱战时每 $500727t1 秒自然降低 $500728q1 点|cffcfa6ff理智值|r。@s:803061:0@]', `ToolTipChs` = '' WHERE `ID` = 500706;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '冰块从天而降，覆盖整片区域。' WHERE `ID` = 9426017;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '昏迷，并每 $t2 秒受到最大生命值 $s2% 的伤害。' WHERE `ID` = 9426007;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '使「传导」与「洪流」的伤害提高 ${$w1}%$?s300619[，并使「电击」每层提高 $300619s1%][]$?s706661[（「洪流」每层额外提高 $706661s1%）][]。\r\n\r\n由「洪流」与「激流之怒」消耗。' WHERE `ID` = 567573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF10 级被动|r\r\n$?s560020[|cFFFFFFFF盐卤|r][|cffffffff震荡|r] 现在会赋予 |cff4fd1c5导电|r，持续 $567573d，最多叠加 $567573u 层，每层使 |cff4fd1c5传导|r 与 |cffffffff洪流|r 的伤害提高 $567573s1%。\r\n\r\n|cffffffff激流之怒|r 与 |cffffffff洪流|r 会触发 |cff4fd1c5传导|r 并消耗全部 |cff4fd1c5导电|r 伤害层数。\r\n@s:567560:0@' WHERE `ID` = 92098;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成 ${$cond($gt($spfr, $spn), $567560m1*$<scalingbp>+$spfr*.585, $567560m1*$<scalingbp>+$spn*.35)} 点冰霜伤害，每层 |cff4fd1c5导电|r 使其提高 $567573s1%（消耗全部层数）。', `ToolTipChs` = '造成 ${$567560m1*$<scalingbp>+$SP*.35} 点冰霜伤害，每层 |cff4fd1c5导电|r 使其提高 $567573s1%（消耗全部层数）。' WHERE `ID` = 567560;

-- 巫医「灵魂战刃」7 个等级（上游移除 AoE 溅射说明）
UPDATE `coa_client_spell_description` SET
    `DescriptionChs` = '投掷幽灵战刃，击中沿途的敌人，造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1} 点，持续 $d.$?s802714[ \r\n\r\n持续时间结束时，对该敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动中施放。施法时间随敏捷缩短。',
    `ToolTipChs` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对该敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` IN (806289, 680906, 562715, 562716, 562717, 562718, 562719);

-- 巫医「灵魂蚀月」7 个等级与「瑟拉图斯之唤」
UPDATE `coa_client_spell_description` SET
    `DescriptionChs` = '向敌人释放你的|cffffffff灵魂|r，每个生效的|cffffffff灵魂|r每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个|cffffffff灵魂|r撞击时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。',
    `ToolTipChs` = '正遭受灵魂蚀月轰击。'
WHERE `ID` IN (801607, 811111, 811112, 811113, 811114, 811115, 811117);
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你身边召唤 5 个|cFFFFFFFF蛇形守卫|r，持续 $572899d。\r\n\r\n受|cffffffff蛇形守卫|r相关加成影响。', `ToolTipChs` = '' WHERE `ID` = 681222;

-- 瓦蕾萨拉 7 个自定义技能（修正旧版误用的 Shadra 名称）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉从每一次命中中汲取力量。与她接触会提升她的饥渴；不让她接触则会使其消退。', `ToolTipChs` = '瓦蕾萨拉命中时饥渴上升，无法接触目标时饥渴下降。' WHERE `ID` = 1004200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉撕裂目标，造成 400 点物理伤害。' WHERE `ID` = 1004210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉猛扑向猎物。' WHERE `ID` = 1004220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉扑落在猎物身上，造成 600 点物理伤害。' WHERE `ID` = 1004221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉正在猎杀你。', `ToolTipChs` = '瓦蕾萨拉正在猎杀你。' WHERE `ID` = 1004230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉横扫周围地面，击退所有敌人。' WHERE `ID` = 1004240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '瓦蕾萨拉被逼入绝境，拼死反扑。', `ToolTipChs` = '伤害、攻击速度与移动速度提高。' WHERE `ID` = 1004250;

-- 武器流血与饰品说明（补回等级系数与跳数）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '重创目标，使其在 $d 内流失 ${($m1+$ppl1)*10} 点生命。', `ToolTipChs` = '' WHERE `ID` = 17153;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '重创目标，使其在 $d 内流失 ${($m1+$ppl1)*10} 点生命。', `ToolTipChs` = '每 $t1 秒因流血损失 $s1 点生命。' WHERE `ID` = 21948;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的法术强度提高 ${$m1+$ppl1} 点，持续 $d。', `ToolTipChs` = '' WHERE `ID` = 27675;
-- End By leewheel
