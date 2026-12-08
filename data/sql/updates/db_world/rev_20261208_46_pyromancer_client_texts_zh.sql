-- 2026-12-08 火焰法师（Pyromancer，职业 24）客户端技能说明中文补写。
--
-- 背景：上游 rev_20261208_42（原 rev_20261207_05_pyromancer_client_texts）新建 26 条
-- coa_client_spell_description，只写 Description / ToolTip，DescriptionChs / ToolTipChs 留空。
-- 库中原本这 26 个 ID 无行（不是清掉既有中文），但中文客户端会因此退回英文说明。
-- 本文件排在其后执行，只补中文列，保留上游英文原文与所有占位符、$d、颜色码、@ext: 标记。
-- 采用 UPDATE，重复执行不产生新行、不改变英文原文。
--
-- By leewheel 2026年12月8日

-- 龙之怒焰 802173
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放你的怒火，对目标造成 ${$m1+$ppl1+$spfi*0.3} 点火焰伤害，无视所有抗性和吸收效果。' WHERE `ID` = 802173;

-- 引燃 800791、502020~502031（持续伤害 + 被驱散反噬）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffff7f7f每跳产生 10 点热量|r\r\n灼烧敌人，在 $d 内造成 ${$m1*7+$spfi*0.09*7} 点火焰伤害。若|cffffffff引燃|r被驱散，将对驱散者造成 ${$803455m2+$803455ppl2+$spfi*1.5} 点火焰伤害。\r\n\r\n可在移动中施放。' WHERE `ID` = 800791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffff7f7f每跳产生 10 点热量|r\r\n灼烧敌人，在 $d 内造成 ${$m1*7+$spfi*0.09*7} 到 ${$M1*7+$spfi*0.09*7} 点火焰伤害。若|cffffffff引燃|r被驱散，将对驱散者造成 ${$803455m2+$803455ppl2+$spfi*1.5} 点火焰伤害。\r\n\r\n可在移动中施放。' WHERE `ID` IN (502020,502021,502022,502023,502024,502025,502026,502027,502028,502029,502030,502031);

-- 灾变 520218（升空 + 落地两段）
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '腾空而起，造成 ${$520220m3+$520220ppl3} 点火焰伤害，击退 $520220a1 码内的敌人并使其眩晕 $/1000;520868s1 秒。\r\n\r\n落地时造成 ${$520219m2+$520219ppl2} 点火焰伤害，击退 $520219a1 码内的敌人并使其眩晕 $/1000;520868s1 秒。' WHERE `ID` = 520218;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '落地时造成 ${$520219m2+$520219ppl2} 点火焰伤害，并击退 $520219a1 码内的敌人。' WHERE `ID` = 520218;

-- 陨石术 500135、500649~500652、502055、502056
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffff7f7f产生 50 点热量|r\r\n召唤一颗陨石砸向 $a1 码区域，对 $i 名敌人造成 ${$m1+0+$spfi*1.25} 点火焰伤害，并使其迷惑 $300985d。造成足够的直接伤害即可打破该效果。' WHERE `ID` IN (500135,500649,500650,500651,500652,502055,502056);

-- 天降杀机 520402
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将一条直线上的敌人定身 $520385d，随后光辉闪耀地向前翱翔，每秒对你下方的敌人造成 ${$520403m1+$520403ppl1+$spfi*1} 点火焰伤害，持续 $520404d。' WHERE `ID` = 520402;

-- 烈焰护体 704275
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '治疗暴击现在会为盟友施加相当于治疗量 $s1% 的吸收护盾，外加 ${$floor($704277ppl1)} 点与你精神值 30% 的加成，持续 $704277d。' WHERE `ID` = 704275;

-- 阿莱克斯塔萨的恩泽 802167
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '解除你周围 $a1 码内所有小队和团队成员身上的全部移动限制效果，并使附近盟友获得昏迷、减速和定身免疫，持续 $803411d。' WHERE `ID` = 802167;

-- 奈萨里奥之坚 520488
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '为所有小队成员施加奈萨里奥之坚，护佑他们免受恐惧。下一个对受护佑的小队成员使用的恐惧效果将会失败，并消耗掉整个小队的护佑。持续 $d。' WHERE `ID` = 520488;
