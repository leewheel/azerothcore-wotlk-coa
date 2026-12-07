-- 2026-12-07 Tinker（职业 28）客户端技能说明中文校正，对应上游 rev_20261207_14/16 的英文修正。
--
-- 上游只改了英文 Description 列；中文在 Spell.dbc 的 zhCN 槽里，DBC 我们不动（禁改 enUS/enUS 之外的槽位规则见备忘），
-- 因此把同样的数值修正写进 coa_client_spell_description 的 DescriptionChs 列，由 AscensionCompat.cpp 按会话语言下发。
--
-- 与上游英文逐条对齐：
--   806762 空中打击  ：$AP+.1 -> $AP*.1（服务端实际按 10% 攻击强度结算）
--   503534 造物主宰  ：${$503549m1} -> ${$503549m1+$503549ppl1}（按等级成长，60 级为 20）
--   803451 建造：机甲：每 $t3 秒消耗 $707474q1 -> 每秒消耗 5 点（Effect[2] 每 200ms 扣 1 废料）
--   803799 至 803803 建造：护盾信标 2 至 6 级：护甲引用改为各自信标光环（803804 至 803808）
-- 803799（1 级）本来就引用 801256，无需改动。
-- By leewheel 20261207

DELETE FROM `coa_client_spell_description` WHERE `ID` IN (806762, 503534, 803451, 803800, 803801, 803802, 803803);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`) VALUES
(806762,
 '|cffffffffAir Strike|r now creates a |cFFFFFFFFCrash Site|r, dealing ${$806763m1+$806763ppl1+$spn*0.11+$AP*.1} Fire damage every $806763t1 sec for $806763d.',
 NULL,
 '|cffffffff空中打击|r 现在会创造一个 |cFFFFFFFF坠毁点|r，每 $806763t1 秒造成 ${$806763m1+$806763ppl1+$spn*0.11+$AP*.1} 点火焰伤害，持续 $806763d。'),
(503534,
 'Damage dealt by your summons now has a $h% chance to increase your attack power and spell power by ${$503549m1+$503549ppl1} for $503549d, stacking $503549u times.',
 NULL,
 '你的召唤物造成的伤害现在有$h%的几率使你的攻击强度和法术强度提高${$503549m1+$503549ppl1}点，持续$503549d，可叠加$503549u层。'),
(803451,
 'Activate your |cFFFFFFFFMechsuit|r, draining 5 |cffc7c7c7Scrap|r every sec, increasing all damage dealt by $801385s3%, your armor by ${$801385m1+$801385ppl1}, and your movement speed by $803329s1%$?s681001[, reducing all damage taken by $801385s2%][].\r\n\r\nIf you run out of |cffc7c7c7Scrap|r while active, you are ejected from the |cffffffffMechsuit|r.\r\n\r\nWhile active, your |cffffffffScrap Shot|r is transformed into |cffffffffGatling Gun|r.@ext:@s:500213:0@:ext@',
 NULL,
 '激活你的|cFFFFFFFF机甲|r，每秒消耗5点|cffc7c7c7废料|r，使所有造成的伤害提高$801385s3%，护甲值提高${$801385m1+$801385ppl1}，移动速度提高$803329s1%$?s681001[，并使受到的伤害降低$801385s2%][]。\r\n\r\n如果激活期间|cffc7c7c7废料|r耗尽，你将被弹出|cffffffff机甲|r。\r\n\r\n激活时，你的|cffffffff废料射击|r将转化为|cffffffff加特林机枪|r。@ext:@s:500213:0@:ext@'),
(803800,
 '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803805m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@',
 NULL,
 '|cffffffff3层充能，15秒充能时间|r\r\n\r\n投下一个护盾信标，持续$d，信标会投射出$706829a码半径的力场，使附近盟友的护甲值提高${$803805m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为$706829a码范围内的盟友施加护盾，吸收${$560709m1*$<scalingbp>+$STA*1+$bh*1.5}点伤害，数值受盟友耐力加成。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'),
(803801,
 '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803806m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@',
 NULL,
 '|cffffffff3层充能，15秒充能时间|r\r\n\r\n投下一个护盾信标，持续$d，信标会投射出$706829a码半径的力场，使附近盟友的护甲值提高${$803806m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为$706829a码范围内的盟友施加护盾，吸收${$560709m1*$<scalingbp>+$STA*1+$bh*1.5}点伤害，数值受盟友耐力加成。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'),
(803802,
 '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803807m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@',
 NULL,
 '|cffffffff3层充能，15秒充能时间|r\r\n\r\n投下一个护盾信标，持续$d，信标会投射出$706829a码半径的力场，使附近盟友的护甲值提高${$803807m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为$706829a码范围内的盟友施加护盾，吸收${$560709m1*$<scalingbp>+$STA*1+$bh*1.5}点伤害，数值受盟友耐力加成。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'),
(803803,
 '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803808m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@',
 NULL,
 '|cffffffff3层充能，15秒充能时间|r\r\n\r\n投下一个护盾信标，持续$d，信标会投射出$706829a码半径的力场，使附近盟友的护甲值提高${$803808m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为$706829a码范围内的盟友施加护盾，吸收${$560709m1*$<scalingbp>+$STA*1+$bh*1.5}点伤害，数值受盟友耐力加成。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@');
