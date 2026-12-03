-- 2026-12-03 归档：毒法师（29 号职业）技能提示第一批。
--
-- 依据老大 2026-12-01 的答复（Venomancer ADR 0026）：
--   O-10（Q-v-4）维诺克斯之怒 805431：增益文本写攻击速度 50%，天赋文本与服务端都是 30%
--     （AscensionVenomancerContracts.cpp 把 Effect[1] 设为 30）；说明与光环提示都改为 30%。
--   O-14（Q-v-8）绿色药膏 9 级 502981 与 1~8 级一样用 $m2（它印的是 803529 的 13）；
--     寡妇制造者 8 级 573341、9 级 573342 用自身 BasePoints（379 与 605）替代字面 35，与 1~7 级一致。
--   O-15（Q-v-9）蘑菇 504543 印 $SP*.25，即服务端采用的系数；孢子领主 804989、向死而生 504855、
--     菌丝之戒 681056 都通过 @s:504543:0@ 引用这段文字。
--
-- 本次归档按规则补齐中文（DescriptionChs / ToolTipChs），中文只写独立列。
--
-- By leewheel 20261203

DELETE FROM `coa_client_spell_description` WHERE `ID` IN (502981, 504543, 573341, 573342, 805431);

INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(502981,
 'Rapidly heal an ally for $o1 over $d.\r\n\r\n$?s705957[After $t2 sec,][At the end of the duration,] this will seek another nearby ally with the lowest health and heal them for ${$m2+$BH*0.244572}. ',
 NULL,
 '在 $d 内快速为一名盟友恢复 $o1 点生命。\r\n\r\n$?s705957[$t2 秒后，][持续时间结束时，]它会寻找附近另一名生命值最低的盟友，为其恢复 ${$m2+$BH*0.244572} 点生命。',
 NULL),
(504543,
 'Drop a |cffffffffMushroom|r near the target that explodes after 2 sec, dealing ${$m1*$<scalingbp>+$SP*.25} Plague Damage to all nearby enemies.',
 NULL,
 '在目标附近种下一朵|cffffffff蘑菇|r，2 秒后爆炸，对附近所有敌人造成 ${$m1*$<scalingbp>+$SP*.25} 点瘟疫伤害。',
 NULL),
(573341,
 '$?a800841[|cffffffff][|cffff3232]Requires Spider Form|r\r\n|cff66ff66Consumes Brood Marks|r\r\nInject shadow venom into an enemy, dealing Shadow damage and reducing their healing received by 50% for $800884d.\r\n   1 Mark: ${(379+$sps*0.45)*1.25} Shadow damage.\r\n   2 Marks: ${(379+$sps*0.45)*1.60} Shadow damage.\r\n   3 Marks: ${(379+$sps*0.45)*2.05} Shadow damage.\r\n   4 Marks: ${(379+$sps*0.45)*2.60} Shadow damage.\r\n   5 Marks: ${(379+$sps*0.45)*3.50} Shadow damage.',
 NULL,
 '$?a800841[|cffffffff][|cffff3232]需要蜘蛛形态|r\r\n|cff66ff66消耗巢穴印记|r\r\n向敌人注入暗影毒液，造成暗影伤害，并使其受到的治疗效果降低 50%，持续 $800884d。\r\n   1 枚印记：${(379+$sps*0.45)*1.25} 点暗影伤害。\r\n   2 枚印记：${(379+$sps*0.45)*1.60} 点暗影伤害。\r\n   3 枚印记：${(379+$sps*0.45)*2.05} 点暗影伤害。\r\n   4 枚印记：${(379+$sps*0.45)*2.60} 点暗影伤害。\r\n   5 枚印记：${(379+$sps*0.45)*3.50} 点暗影伤害。',
 NULL),
(573342,
 '$?a800841[|cffffffff][|cffff3232]Requires Spider Form|r\r\n|cff66ff66Consumes Brood Marks|r\r\nInject shadow venom into an enemy, dealing Shadow damage and reducing their healing received by 50% for $800884d.\r\n   1 Mark: ${(605+$sps*0.45)*1.25} Shadow damage.\r\n   2 Marks: ${(605+$sps*0.45)*1.60} Shadow damage.\r\n   3 Marks: ${(605+$sps*0.45)*2.05} Shadow damage.\r\n   4 Marks: ${(605+$sps*0.45)*2.60} Shadow damage.\r\n   5 Marks: ${(605+$sps*0.45)*3.50} Shadow damage.',
 NULL,
 '$?a800841[|cffffffff][|cffff3232]需要蜘蛛形态|r\r\n|cff66ff66消耗巢穴印记|r\r\n向敌人注入暗影毒液，造成暗影伤害，并使其受到的治疗效果降低 50%，持续 $800884d。\r\n   1 枚印记：${(605+$sps*0.45)*1.25} 点暗影伤害。\r\n   2 枚印记：${(605+$sps*0.45)*1.60} 点暗影伤害。\r\n   3 枚印记：${(605+$sps*0.45)*2.05} 点暗影伤害。\r\n   4 枚印记：${(605+$sps*0.45)*2.60} 点暗影伤害。\r\n   5 枚印记：${(605+$sps*0.45)*3.50} 点暗影伤害。',
 NULL),
(805431,
 'Enraged. Damage dealt increased by $s1% and attack speed increased by 30%.',
 'Enraged. Damage dealt increased by ${$w1}% and attack speed increased by 30%.',
 '狂怒。造成的伤害提高 $s1%，攻击速度提高 30%。',
 '狂怒。造成的伤害提高 ${$w1}%，攻击速度提高 30%。');

-- End By leewheel
