-- 2026-12-03 第二步：把 Spell.dbc 的简体中文完整写入中文列。
--
-- 中文来源：patch-ZZN.mpq 里的 Spell.dbc（正本，244,893 条），
--   第 170 列 Description 的 zhCN 槽 -> DescriptionChs
--   第 187 列 AuraDescription 的 zhCN 槽 -> ToolTipChs
-- 不取任何旧服务器数据、不取 patch-zhCN 的旧版本，全部以正本 DBC 为准。
--
-- 本次写入：DescriptionChs 4595 条、ToolTipChs 3892 条（合计 4616 条技能有中文）。
-- 剩余未覆盖的（DBC 本身没有中文）：说明 23 条、提示 726 条，另做第三步人工补译。
--
-- 只写中文列，Description / ToolTip 的英文内容不动。
-- By leewheel 20261203

UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的棕色马。

|cFF33FFF0地面坐骑|r', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的灰狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的白色战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 468;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的黑马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 470;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的帕洛米诺马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 471;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的杂色马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 472;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的黑狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 578;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的红狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的森林狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的冬狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的虚空幼龙。只能在德拉诺或诺森德召唤。' WHERE `ID` = 3363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹地狱战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 5784;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的栗色母马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6648;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的恐狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6653;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的棕狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6654;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的灰山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黑山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6896;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的蓝色山羊。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 6897;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的白山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6898;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的棕山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 6899;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的条纹霜刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 8394;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的翡翠迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 8395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 8396;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的骸骨战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 8980;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的黑色夜刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10787;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的斑点霜刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的孟加拉虎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10790;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的条纹夜刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的象牙迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿松石色迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的紫色迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 10800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 10801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 10802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 10803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的陆行鸟。' WHERE `ID` = 10804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的红色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 10969;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '腐蚀性酸液，每3秒造成${$abs(0)}点自然伤害，并使你能够忽略目标$s2%的护甲，持续$d。', `ToolTipChs` = '周期性自然伤害，并允许你忽略目标$s2%的护甲。' WHERE `ID` = 13526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13819;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的白色机械陆行鸟B型。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 15779;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的绿色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 15780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 15781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑色夜刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16055;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的远古霜刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16056;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的原始猎豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黄纹猎豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的金鬃猎豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的红狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16080;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的冬狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16081;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的帕拉丁诺马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16082;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹白色战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16083;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的杂斑红色迅猛龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 16084;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的冬泉霜刃豹。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的白色迅猛龙。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17453;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的未涂色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17454;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的紫色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17455;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的红蓝相间机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的荧光绿色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的冰蓝色机械陆行鸟A型。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的霜山羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑山羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17461;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的红色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17462;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的棕色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17464;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿色骸骨军马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17465;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散瑞文戴尔男爵的死亡战驹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 17481;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 18363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的灰色科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 18989;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的棕色科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 18990;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿色科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 18991;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的青色科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 18992;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22717;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色作战科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22718;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一台可供骑乘的黑色作战陆行鸟。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22719;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22720;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色作战迅猛龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22721;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的红色骷髅战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22722;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22723;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 22724;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹恐惧战马，作为坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23161;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹军马作为坐骑。这是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 23214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷雾刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷晨刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷霜刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹迅捷黄色机械陆行鸟。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹迅捷白色机械陆行鸟。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹迅捷绿色机械陆行鸟。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷帕拉丁诺马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷白色战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23228;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷棕色战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷棕色山羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23238;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷灰色山羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23239;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷白色山羊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷蓝色迅猛龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23241;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷橄榄色迅猛龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷橙色迅猛龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色骷髅战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的大型白色科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的大型灰色科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的大型棕色科多兽。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23249;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷棕狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23250;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷森林狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23251;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷灰狼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷雷刃豹。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的霜狼嗥叫者。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23509;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的雷矛军用战骑。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 23510;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散血领主曼多基尔的迅猛龙。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 24242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散高阶祭司塞卡尔的猛虎。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 24252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的彩色幼龙。这是一头非常快的坐骑。你想得美！', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 24576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头驯鹿坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 25675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的驯鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 25858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的驯鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 25859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可骑乘的其拉作战坦克。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 25863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉地下的其拉坦克钻出地面。这只其拉虫服从召唤者，可在安其拉废墟和安其拉神殿中作为坐骑使用。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 25953;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉地下的其拉坦克钻出地面。这只其拉虫服从召唤者，可在安其拉废墟和安其拉神殿中作为坐骑使用。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 26054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉地下的其拉坦克钻出地面。这只其拉虫服从召唤者，可在安其拉废墟和安其拉神殿中作为坐骑使用。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 26055;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉地下的其拉坦克钻出地面。这只其拉虫服从召唤者，可在安其拉废墟和安其拉神殿中作为坐骑使用。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 26056;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的其拉作战坦克。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 26655;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑色其拉作战坦克。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 26656;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的虚空幼龙。这是一匹非常快的坐骑。你想得美！', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 28828;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的纳克萨玛斯死亡军马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 29059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的海龟。它或许很慢，但能让你歇歇脚！', `ToolTipChs` = '稳扎稳打…' WHERE `ID` = 30174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤凯塞尔的雷象前来助战！', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 30829;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹军马，作为坐骑使用。移动速度提高$s2%。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 30837;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的其拉作战坦克。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 31700;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤凯塞尔的雷象来协助你！', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 31973;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的金色狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的乌黑狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32239;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的雪白狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷蓝色狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黄褐色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32244;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32245;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷红色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷红色狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷绿色狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32290;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷紫色狮鹫。这是一种非常迅捷的坐骑。' WHERE `ID` = 32292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷绿色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32295;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷黄色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32296;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷紫色双足飞龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 32297;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的凤凰。这是一种非常快的坐骑。仅能在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 32345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹劣质的可骑乘双足飞龙坐骑。这是一种慢得令人难以忍受的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 32420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色机械陆行鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 33630;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的机械陆行鸟。', `ToolTipChs` = '移动速度降低${$w2}%。' WHERE `ID` = 33631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷粉色陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 33660;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的渡鸦坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的棕色雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34406;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的巨型精英雷象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34407;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹军马作为坐骑。这是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 34767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色作战塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34790;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的红色陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的钴蓝作战塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34896;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的白色作战塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34897;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的银色作战塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34898;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的棕色作战塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 34899;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的紫色陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑色陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35022;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷绿色陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷紫色陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷作战陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的灰色雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35710;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的紫色雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35711;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的大型绿色雷象。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35712;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的大型蓝色雷象。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35713;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的大型紫色雷象。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 35714;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散猎手阿图门的战马。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 36702;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。' WHERE `ID` = 37015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇虚空幼龙。' WHERE `ID` = 37676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只可供骑乘的钴蓝骑乘塔布羊。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 39315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只可供骑乘的暗色骑乘塔布羊。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 39316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只可供骑乘的银色骑乘塔布羊。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 39317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的褐色塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 39318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的白色塔布羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 39319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷黎明刃豹。这是一种非常快的坐骑。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 39450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的绿色骑乘虚空鳐。这是一种速度非常快的坐骑。' WHERE `ID` = 39798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的红色骑乘虚空鳐。这是一种速度非常快的坐骑。' WHERE `ID` = 39800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的紫色骑乘虚空鳐。这是一种速度非常快的坐骑。' WHERE `ID` = 39801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的银色骑乘虚空鳐。这是一种速度非常快的坐骑。' WHERE `ID` = 39802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的蓝色骑乘虚空鳐。这是一种速度非常快的坐骑。' WHERE `ID` = 39803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的裂蹄牛。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 39910;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的凤凰。这是一种速度极快的坐骑。

这是一种极其稀有的坐骑，由凯尔萨斯以1%的掉落几率获得！' WHERE `ID` = 40192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的虚空幼龙坐骑。这是一种极其快速的坐骑。此坐骑仅能在外域召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 40212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只巨型乌鸦坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 41252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41513;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的蓝色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41514;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的钴蓝色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41515;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的紫色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41516;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的翠绿色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41517;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的紫罗兰色灵翼幼龙。这是一种非常迅捷的坐骑。' WHERE `ID` = 41518;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '变身为熊形态，使近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2%。同时保护施法者免受变形术效果影响，并允许使用多种熊形态技能。

变身动作会移除施法者身上的变形术和移动限制效果。', `ToolTipChs` = '免疫变形效果。近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2点。' WHERE `ID` = 42363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '变身为熊形态，使近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2%。同时保护施法者免受变形术效果影响，并允许使用多种熊形态技能。

变身动作会移除施法者身上的变形术和移动限制效果。', `ToolTipChs` = '免疫变形效果。近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2点。' WHERE `ID` = 42387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一柄飞行扫帚！仅可在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 42667;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一柄迅捷飞行扫帚！这是一种非常快速的坐骑。此坐骑仅可在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 42668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一柄魔法扫帚！', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 42680;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一柄迅捷魔法扫帚！这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 42683;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一把摇晃的魔法扫帚！几乎无法正常使用。', `ToolTipChs` = '稳扎稳打…' WHERE `ID` = 42692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的装甲幽灵虎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 42776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的幽灵虎。这是一种自适应坐骑。', `ToolTipChs` = '速度提高$s2%。' WHERE `ID` = 42777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的野蛮虚空幼龙。' WHERE `ID` = 43516;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 43688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的冰霜巨龙。这是一种非常快速的坐骑。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 43810;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '拉姆斯登的私人战羊之一' WHERE `ID` = 43880;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '你被借予了一只赛羊。' WHERE `ID` = 43883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的美酒节赛羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 43899;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷美酒节赛羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 43900;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的塞纳里奥作战角鹰兽。这是一种速度非常快的坐骑。' WHERE `ID` = 43927;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架涡轮加速飞行器。需要375点工程学技能才能骑乘。', `ToolTipChs` = '移动速度提高$?s33391[100%][60%]。' WHERE `ID` = 44151;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架飞行器。需要300点工程学技能才能骑乘。', `ToolTipChs` = '移动速度提高$?s33391[100%][60%]。' WHERE `ID` = 44153;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的无情角斗士的虚空幼龙坐骑。这是一种极快的坐骑。此坐骑仅能在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 44317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头驯鹿坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 44655;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的无情虚空幼龙坐骑。' WHERE `ID` = 44744;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 44824;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 44825;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的海龟。它或许很慢，但能让你歇歇脚！', `ToolTipChs` = '稳扎稳打…' WHERE `ID` = 45177;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散可供骑乘的X-51虚空火箭坐骑。这是一种速度极快的坐骑。' WHERE `ID` = 46197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散可供骑乘的X-51虚空火箭极限版坐骑。这是一种速度极快的坐骑。' WHERE `ID` = 46199;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散凯尔萨斯·逐日者的陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 46628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的雷象。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 47037;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄可骑乘的魔法扫帚！该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 47977;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的无头骑士的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 48023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的无头骑士的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 48024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散无头骑士的战马。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 48025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑色战象。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 48027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的可骑乘阿彻鲁斯死亡战马。这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 48778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的迅捷斑马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 48954;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的复仇虚空幼龙坐骑。' WHERE `ID` = 49193;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为迅捷斑马的坐骑。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 49322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的啤酒节科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 49378;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的大型啤酒节科多兽。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 49379;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '引领一场时尚的游行。', `ToolTipChs` = '引领一场时尚的游行。' WHERE `ID` = 49908;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迁跃追猎者。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 50281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的美酒节科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 50869;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的美酒节山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 50870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只名为大型战斗熊的坐骑。此坐骑会根据你的骑术技能和所在区域而变化。' WHERE `ID` = 51412;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的无头骑士的坐骑。', `ToolTipChs` = '地面速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 51617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的无头骑士的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 51621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的冰霜巨龙坐骑。这是一头非常快速的坐骑。此坐骑仅可在外域和诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 51960;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑锋骸骨狮鹫。该坐骑只能在外域和诺森德召唤。坐骑速度取决于你的骑术技能。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 54726;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑锋骸骨狮鹫。该坐骑只能在外域和诺森德召唤。坐骑速度取决于你的骑术技能。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 54727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑锋骸骨狮鹫。该坐骑只能在外域和诺森德召唤。坐骑速度取决于你的骑术技能。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 54729;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的白色北极熊。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 54753;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一头迅捷幽灵狮鹫。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 55164;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的阿曼尼战熊。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 55293;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '驾驶并停放一辆拉风的机械路霸。这是一套非常快速的轮子。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 55531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的残酷虚空幼龙坐骑。' WHERE `ID` = 58615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷棕色战马。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 58819;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暴雪巨熊。该坐骑会根据你的骑术技能而变化。' WHERE `ID` = 58983;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大暴风雪熊。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 58997;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头大暴风雪熊。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 58999;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的碧蓝幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的蓝色幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的青铜幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的红色幼龙。这是一种速度非常快的 mount。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的暮光幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色北极熊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的棕色北极熊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战争猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59785;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战争猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长毛猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长毛猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的冰霜猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59797;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的冰霜猛犸象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 59799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的巨型冰霜猛犸象。这是一种非常快速的坐骑，可搭载3名乘客。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 59802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的巨型冰霜猛犸象。这是一种非常快速的坐骑，可搭载3名乘客。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 59804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的红色始祖幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59961;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色始祖幼龙。这是一种速度极其快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 59976;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色始祖幼龙。' WHERE `ID` = 59996;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迷失始祖幼龙。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 60002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的染疫始祖幼龙。这是一种速度极其快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 60021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色灵翼幼龙。这是一种非常快速的坐骑。此坐骑只能在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 60024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 60025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的装甲棕熊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 60114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的装甲棕熊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 60116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 60118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色战熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 60119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一头租借的双足飞龙坐骑。这不是很快的坐骑。' WHERE `ID` = 60120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的大型旅行猛犸象。这是一种非常快速的坐骑，可搭载3名乘客并携带商人。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 60136;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的大型旅行猛犸象。这是一种非常快速的坐骑，可搭载3名乘客并携带商人。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 60140;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '骑乘并停放一辆拉风的机械路霸。这是一套非常迅捷的座驾。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 60424;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的装甲雪色狮鹫。这是一种非常迅捷的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 61229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的装甲蓝色双足飞龙。这是一种非常迅捷的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 61230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一把迅捷魔法扫帚！这是速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的绿色始祖幼龙。这是一种非常迅捷的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 61294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张可供骑乘的华丽飞毯坐骑。这是一种非常迅捷的坐骑。' WHERE `ID` = 61309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤旅行者的苔原猛犸象，还附带两位伙伴！这是一头非常迅捷的猛犸象！', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61425;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张迅捷月布飞毯。这是一张非常迅捷的飞毯。只能在外域和诺森德使用。需要裁缝技能达到450点才能骑乘。' WHERE `ID` = 61442;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张迅捷暗纹飞毯。这是一张非常迅捷的飞毯。只能在外域和诺森德使用。需要裁缝技能达到450点才能骑乘。' WHERE `ID` = 61444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张迅捷魔焰飞毯。这是一张非常迅捷的飞毯。只能在外域和诺森德使用。需要裁缝技能达到450点才能骑乘。' WHERE `ID` = 61446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤旅行者的苔原猛犸象，还附带两位伙伴！这是一头非常迅捷的猛犸象！', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61447;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张可供骑乘的飞毯坐骑。这是一种非常迅捷的坐骑。' WHERE `ID` = 61451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤黑色重型作战猛犸象！这是一头非常迅捷的猛犸象！允许与驾驶者同队伍的两名乘客登乘。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61465;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤黑色战争猛犸象！这是一头非常迅捷的猛犸象！允许与驾驶者同队伍的两名乘客骑乘。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61467;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤冰霜猛犸象！这是一头非常迅捷的猛犸象！允许与驾驶者同队伍的两名乘客骑乘。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61469;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤冰霜猛犸象！这是一头非常迅捷的猛犸象！允许与驾驶者同队伍的两名乘客骑乘。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 61470;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 61996;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 61997;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的黑色龙鹰坐骑。这是一种非常快速的坐骑。此坐骑只能在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 62048;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的暴风城军马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的暗矛迅猛龙。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63635;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的铁炉堡山羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63636;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的达纳苏斯夜刃豹。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63637;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的诺莫瑞根机械陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63638;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的埃索达雷象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的奥格瑞玛战狼。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的雷霆崖科多兽。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的银月城陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的被遗忘者战马。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 63643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个可供骑乘的机械侏儒头部。这是一个非常快速的构造体。此构造体只能在外域或诺森德召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 63796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的银色狮鹫。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 63844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的铁缚元龙。这是一种速度极快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 63956;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的锈蚀元龙。这是一种速度极快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 63963;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色骸骨战马。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 64656;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的白色科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 64657;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 64658;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的毒皮魔暴龙。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 64659;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的借用的狮鹫坐骑。此坐骑只能在风暴峭壁、冰冠冰川和索拉查盆地召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 64681;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的海龟。此坐骑在陆地上移动速度不快，但她是游泳健将。

由于她性情沉稳，游泳速度不受增加或减少坐骑速度效果的影响。', `ToolTipChs` = '游泳速度提高${$w2}%。' WHERE `ID` = 64731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的借用的双足飞龙坐骑。此坐骑只能在风暴峭壁、冰冠冰川和索拉查盆地召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 64761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的致命角斗士的冰霜巨龙。这是一种速度极快的坐骑。该坐骑只能在外域或诺森德召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 64927;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 64977;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大暴雪熊。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 64992;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只大暴雪熊。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 64993;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的狂怒角斗士的冰霜巨龙。这是一种速度极快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 65439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的大型红色雷象。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65637;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的迅捷夜刃豹。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65638;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷红色陆行鸟。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的迅捷灰马。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的大型金色科多兽。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可供骑乘的涡轮加速器。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷紫山羊。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷紫色迅猛龙。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的白色骸骨战马。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65645;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷枣红狼。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 65646;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的魔法公鸡。不，说真的，这是一匹非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 65917;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的银色盟约角鹰兽坐骑。这是一头非常迅捷的坐骑。该坐骑只能在Outland或Northrend召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 66087;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的夺日者龙鹰坐骑。这是一头非常迅捷的坐骑。该坐骑只能在Outland或Northrend召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 66088;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的奎尔多雷战马。这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 66090;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的夺日者陆行鸟。这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 66091;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为魔法公鸡的骑乘坐骑。该坐骑会根据你的骑术技能和所在位置而变化。' WHERE `ID` = 66122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的魔法公鸡。不，说真的，这是一匹非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 66123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的魔法公鸡。不，说真的，这是一匹非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 66124;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的赭色骸骨战马。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 66846;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的条纹晨刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 66847;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹银色军马作为坐骑。这是一匹非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 66906;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹银色战马作为坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 66907;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的无情角斗士的冰霜巨龙坐骑。这是一种速度极快的坐骑。此坐骑只能在外域或诺森德召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 67336;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的银色战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 67466;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的迅捷部落战狼。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 68056;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的迅捷联盟战马。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 68057;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的十字军的白色战马。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 68187;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的十字军的黑色战马。这是一种速度极快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 68188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的小白马驹。此坐骑的速度根据你的骑术技能而变化。', `ToolTipChs` = '根据你的骑术技能提高速度。' WHERE `ID` = 68768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的小型白色迅猛龙。此坐骑的速度根据你的骑术技能而变化。', `ToolTipChs` = '根据你的骑术技能提高速度。' WHERE `ID` = 68769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 69395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的大型爱心火箭。这只坐骑会根据你的骑术技能和所在区域改变外观。' WHERE `ID` = 71342;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '稳扎稳打…' WHERE `ID` = 71343;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 71344;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 71345;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 71346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面速度提高${$w3}%。飞行速度提高${$w2}%。' WHERE `ID` = 71347;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 71349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的狂怒角斗士的冰霜巨龙坐骑。这是一种速度极快的坐骑。此坐骑只能在 外域或诺森德召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 71810;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散无敌。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 72281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散无敌。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 72282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散无敌。', `ToolTipChs` = '地面速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 72283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的无敌。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 72284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散飞行亡灵战马无敌。该坐骑会根据你的骑术技能和所在位置改变外观。' WHERE `ID` = 72286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的冰缚霜巢征服者。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 72807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的血浴霜巢征服者。这是一种速度非常快的坐骑。该坐骑只能在诺森德或外域召唤。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 72808;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的可骑乘的红色死亡战马。这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 73313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的炽焰角鹰兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 74854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的炽焰角鹰兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 74855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽热角鹰兽。该坐骑会根据你的骑术技能而变化。' WHERE `ID` = 74856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的毛茸茸的白犀牛。这是一种非常快速的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 74918;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张华丽飞毯。这是一张非常迅捷的飞毯。仅可在外域和诺森德使用。需要裁缝技能425点才能骑乘。', `ToolTipChs` = '飞行速度提高${$w3}%。你可千万别闭眼！' WHERE `ID` = 75387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张冰霜飞毯。这是一张非常迅捷的飞毯。仅可在外域和诺森德使用。需要裁缝技能425点才能骑乘。', `ToolTipChs` = '飞行速度提高${$w3}%。一个全新的奇妙视角！' WHERE `ID` = 75596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头天界战马。

此坐骑会根据你的骑术技能和所处位置改变形态。' WHERE `ID` = 75614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 75617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 75618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 75619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 75620;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w3}%。' WHERE `ID` = 75957;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w3}%。' WHERE `ID` = 75972;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一架X-53观光火箭。这个双人坐骑的速度取决于你的骑术技能。' WHERE `ID` = 75973;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 76153;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '飞行速度提高${$w3}%。' WHERE `ID` = 76154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的磷光石龙。' WHERE `ID` = 79010;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的磷光石龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 79015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的磷光石龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 79019;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 79020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 79021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰地狱火。' WHERE `ID` = 79024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79035;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79036;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰地狱火。' WHERE `ID` = 79040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79042;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79043;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79044;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜裂地狱火。' WHERE `ID` = 79045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰片地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79046;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰片地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79047;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79048;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79049;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的耀核地狱火。' WHERE `ID` = 79050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的焰核地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79051;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的焰核地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79053;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79056;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的地狱火地狱火。' WHERE `ID` = 79059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪火地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79064;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪火地狱火。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 79067;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 79069;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '全元素抗性提高$s1点。', `ToolTipChs` = '全元素抗性提高$s1点。' WHERE `ID` = 80023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泰瑞尔的天界战马。' WHERE `ID` = 83102;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泰瑞尔战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 83103;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泰瑞尔战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 83104;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 83105;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 83106;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的荣耀血铸战马。' WHERE `ID` = 84194;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尊贵血铸战驹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 84196;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尊贵血铸战驹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 84197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 84198;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 84199;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红天际翱翔者。' WHERE `ID` = 84279;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深红天行者。', `ToolTipChs` = '移动速度提高${$w2}%。

赤红天行者是第7赛季的以太货箱专属奖励。' WHERE `ID` = 84280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深红天行者。', `ToolTipChs` = '移动速度提高${$w2}%。

赤红天行者是第7赛季的以太货箱专属奖励。' WHERE `ID` = 84281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

赤红天行者是来自灵质货箱的第七赛季专属物品。' WHERE `ID` = 84282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

赤红天行者是来自灵质货箱的第七赛季专属物品。' WHERE `ID` = 84283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将你送回奥格瑞玛入口。' WHERE `ID` = 84288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将你送回暴风城入口。' WHERE `ID` = 84289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在野外开启高风险模式时死亡，将掉落已装备的物品；若装备已投保，则改为掉落魔能金币和背包中的物品。

开启高风险野外PvP模式，在野外击杀生物或玩家可获得15%额外经验值。高风险模式下无法使用飞行坐骑。

允许你在野外拾取新的制造材料、血铸PvP装备和战争印记，并可与隐藏宝箱和野兽巢穴互动。

仅可在休息区域施放！' WHERE `ID` = 84421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗月飞艇。' WHERE `ID` = 84794;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗月飞艇。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 84795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗月飞艇。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 84796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 84797;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 84798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91624;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91626;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91627;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91629;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91657;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91659;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91660;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残战蛛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91661;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91662;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91663;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残战蛛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91664;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91665;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91666;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91667;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91670;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91671;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91672;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91673;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91679;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91680;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91681;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91683;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91685;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91686;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91687;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91689;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91690;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91691;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91695;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91696;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91697;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91698;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91699;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91700;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91701;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91702;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91703;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91704;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91705;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91709;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91711;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91712;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91713;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91714;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91715;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91716;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91717;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91718;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91719;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91720;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91721;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀雅顿蛾。' WHERE `ID` = 91727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮光振翅雅顿蛾。' WHERE `ID` = 91728;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的柔光闪烁蛾。' WHERE `ID` = 91729;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的活力振翅蝶。' WHERE `ID` = 91730;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91733;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91735;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91737;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91738;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91739;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91740;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91741;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91743;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91744;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91745;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91746;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91747;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91749;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 91750;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑铁猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91929;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的翠绿相位猎手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 91930;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·冬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·夏。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·春。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·秋。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91934;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·春。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·夏。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·秋。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的漫游古树·冬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 91939;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的酸液喷吐者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 92445;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的腐牙撕咬者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 92446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的深红涎喉兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 92449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的邪恶魔仆。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 92450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '$?j1g[地面移动速度提高$j1g%。][]$?j1f[飞行速度提高$j1f%。][]$?j1s[游泳速度提高$j1s%。][]' WHERE `ID` = 92497;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '右键点击召唤或解散你的伙伴。无法在高风险开放世界中召唤。' WHERE `ID` = 93417;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战戈姆（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战戈姆（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战蜗牛（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战蜗牛（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战狼（绿色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93711;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战狼（橙色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93712;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴战狼（紫色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93713;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀荒蛾。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀荒蛾。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀亚登蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93733;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀亚登蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93734;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮颤亚登蛾。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93735;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮颤亚登蛾。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93736;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮颤亚登蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93737;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮颤亚登蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93738;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的丝滑闪蛾。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93741;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的丝滑闪蛾。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的丝滑闪蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93743;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的丝滑闪蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93744;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳振翅蛾。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93745;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳振翅蛾。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93746;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳振翅蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93747;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳振翅蛾。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93748;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲霜牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗牙战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白打击战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤烟战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔蹄战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜噬战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93877;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石皮战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93878;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赭蹄战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93879;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔皮战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93880;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养岩牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93881;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型灰牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93882;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的野生血牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橡木战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 93884;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶翔天者（联盟）。' WHERE `ID` = 93909;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（联盟）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93910;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（联盟）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93911;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（联盟）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93912;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（联盟）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93913;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残飞天掠行者（部落）。' WHERE `ID` = 93915;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（部落）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 93916;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（部落）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 93917;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（部落）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93918;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残掠天者（部落）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 93919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶卡多雷战刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94766;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶夜翼卡多雷战刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战龟（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战龟（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶吉尔尼斯战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94770;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94771;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶黑色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶白色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94773;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战狼（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争蜥蜴（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争蜥蜴（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争蟾蜍（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争蟾蜍（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94779;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争狐狸（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争狐狸（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94782;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94783;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94784;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争蝎子。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94785;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战马（蓝色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94786;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战马（铜色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94787;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战马（红色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战马（银色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争潜猎豹（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94790;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争三轮车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争梦爪（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争梦爪（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94794;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争月爆（联盟）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶战争月爆（部落）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的部落凶恶战争蜘蛛（红色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94797;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的部落凶恶战争蜘蛛（蓝色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的部落凶恶战争蜘蛛（黑色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的联盟凶恶战争蜘蛛（棕色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的联盟凶恶战争蜘蛛（黑色）。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 94801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的艾里丝拉炽焰龙鹰。这是一种非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 101542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶残战争迅猛龙。这是一种非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 102107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将施法者变为红色蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将施法者变为蓝色蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将施法者变为棕色蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将施法者变为紫色蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿地下的巢穴中钻出。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿地下的巢穴中钻出。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿地下的巢穴中钻出。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿地下的巢穴中钻出。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿下方的巢穴中钻出。这只其拉虫服从召唤者。任何对骑乘者的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿下方的巢穴中钻出。这只其拉虫服从召唤者。任何对骑乘者的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿下方的巢穴中钻出。这只其拉虫服从召唤者。任何对骑乘者的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉虫坦克从安其拉神殿下方的巢穴中钻出。这只其拉虫服从召唤者。任何对骑乘者的敌对行为都会迫使坦克钻回地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 102249;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇虚空幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 103066;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇虚空幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 103067;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇虚空幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 103068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇虚空幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 103069;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的残暴虚空幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 103070;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的残暴虚空幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 103071;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的残暴虚空幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 103072;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的残暴虚空幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 103073;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的阿克图斯。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 103074;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 113003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 143688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散铁甲战狼。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散铁甲战狼。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '移动速度提高${$w2}。完成铁人挑战即可获得此坐骑！' WHERE `ID` = 170014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散铁甲战狼。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '移动速度提高${$w2}%。完成铁人挑战即可获得此坐骑！' WHERE `ID` = 170015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散烈焰渡鸦。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170016;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散焰触渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散焰触渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散霜鬃战马。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170019;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冰霜冲锋者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冰霜战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散白色死亡战马。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170022;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散白色死亡战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散白色死亡战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散凶暴战狮。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散凶残战狮。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散凶残战狮。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散荣耀战马。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尊贵战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尊贵战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170030;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散荣耀战狼。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 170031;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尊贵战狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170032;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尊贵战狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170033;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散镀金魔暴龙。该坐骑会根据你的骑术等级和所在区域改变形态。' WHERE `ID` = 170034;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散镀金迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170035;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散镀金迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170036;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散亡灵魔暴龙。该坐骑会根据你的骑术等级和所在区域改变形态。' WHERE `ID` = 170037;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散亡灵迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170038;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散亡灵迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170039;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散古拉巴什血喉迅猛龙。该坐骑会根据你的骑术等级和所在区域改变形态。' WHERE `ID` = 170040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散古拉巴什血迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散古拉巴什血迅猛龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 170042;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散可骑乘的大灾变角斗士暮光幼龙坐骑。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 170043;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的恶魔角斗士的风暴巨龙坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 170045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的蓝色凶恶战争机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 200734;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑色凶恶战争机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 200735;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的红色凶恶战争机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 200736;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 243688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的梦境逐云者。

“骑乘这匹坐骑时，你的思绪常常飘向远方。”', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 254075;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的梦境逐云者。

“骑乘这匹坐骑时，你的思绪常常飘向远方。”', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 254076;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。

"骑乘此坐骑时，你的思绪常会飘向远方。"' WHERE `ID` = 254077;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[ph]', `ToolTipChs` = '速度提高${$w2}%' WHERE `ID` = 255835;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '跃上神圣战马，移动速度提高$280260s2%，并每$280261t3秒践踏附近敌人，造成${$280261m3+$280261ppl3+$AP*.2+$sph*.4}点神圣伤害，并使其移动速度降低$280264s1%，持续$280264d，持续$d。

施放法术或技能将提前结束此效果。', `ToolTipChs` = '移动速度提高${$w2}%。对附近的敌人造成神圣伤害。' WHERE `ID` = 280262;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只巨型跳舞北极熊，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286738;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一枚矿车火箭，这是一款独特且速度极快的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286739;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆赛车豆荚，这是一款特殊坐骑，只有大奖赛冠军才能在赛道外骑乘。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286740;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只海蓝宝石海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286741;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蔚蓝海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翡翠海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286743;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286744;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只紫水晶海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286745;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑曜石海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286746;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只琥珀七海海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286747;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只虎纹七海海马，这是一款水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286748;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只幽灵熊，这是一款速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286749;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色幽灵熊，这是一款速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286750;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只棕色坐骑骆驼，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286751;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只灰色坐骑骆驼，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286752;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只肉桂色坐骑骆驼，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286753;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只白色坐骑骆驼，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286754;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹威严战马，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286755;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹荣耀战马，这是一款速度快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286756;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹英勇战马，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286757;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹胜利战马，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286758;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹胜利战狼，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286759;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹英勇战狼，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286760;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹荣耀战狼，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹威严战狼，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286762;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂刺客的地狱摩托，速度极快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286763;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆涡轮增压改装车，这辆3人坐骑速度极快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286764;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆地精涡轮三轮车，这是一匹快速坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286765;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆地精三轮车，这是一匹快速坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286766;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散巨龙之魂，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉作战坦克从安其拉神殿地下的巢穴中现身。其拉作战坦克会服从召唤者，并可在整个艾泽拉斯作为坐骑使用。由于其独特特性，它能达到极高的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉作战坦克从安其拉神殿地下的巢穴中现身。其拉作战坦克会服从召唤者，并可在整个艾泽拉斯作为坐骑使用。由于其独特特性，它能达到极高的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉作战坦克从安其拉神殿地下的巢穴中现身。其拉作战坦克会服从召唤者，并可在整个艾泽拉斯作为坐骑使用。由于其独特特性，它能达到极高的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286770;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只其拉作战坦克从安其拉神殿地下的巢穴中现身。其拉作战坦克会服从召唤者，并可在整个艾泽拉斯作为坐骑使用。由于其独特特性，它能达到极高的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286771;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只象牙骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只化石骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286773;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗色骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翡翠骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只琥珀骷髅迅猛龙，这是一匹非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红宝石骷髅迅猛龙，这是一匹速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只极地骷髅迅猛龙，这是一匹速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286779;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只攻城刃豹，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只攻城鬣狗，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆琥珀色其拉攻城坦克，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286782;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆暗色其拉攻城坦克，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286783;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆翡翠色其拉攻城坦克，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286784;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆熔火其拉攻城坦克，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286785;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翠绿龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286786;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只沉积龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286787;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只琥珀龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只荒野龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只硫磺龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286790;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只异域龟甲龙。这是一头水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蔚蓝跃水鱼。这是一头水下速度极快的坐骑。', `ToolTipChs` = '地面速度提高 $s3%，游泳速度提高 $s2%。' WHERE `ID` = 286792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只碧蓝跃水鱼。这是一头水下速度极快的坐骑。', `ToolTipChs` = '地面速度提高 $s3%，游泳速度提高 $s2%。' WHERE `ID` = 286793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗色跃水鱼。这是一头水下速度极快的坐骑。', `ToolTipChs` = '地面速度提高 $s3%，游泳速度提高 $s2%。' WHERE `ID` = 286794;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只元素跃水鱼。这是一头水下速度极快的坐骑。', `ToolTipChs` = '地面速度提高 $s3%，游泳速度提高 $s2%。' WHERE `ID` = 286795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能跃水鱼。这是一头水下速度极快的坐骑。', `ToolTipChs` = '地面速度提高 $s3%，游泳速度提高 $s2%。' WHERE `ID` = 286796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头多彩暗影龙，这是一头速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286797;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色旺卡，这是一头来自复仇世界的迅捷传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐光红色旺卡，这是一头来自复仇世界的相当迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只熔岩旺卡，这是一头来自复仇世界的非常迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暮色旺卡，这是一头来自复仇世界的极速传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色旺卡，这是一头来自复仇世界的迅捷传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐光黄色旺卡，这是一头来自复仇世界的相当迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只海盗旺卡，这是一头来自复仇世界的非常迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只掠夺者旺卡，这是一头来自复仇世界的极速传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只橙色旺卡，这是一头来自复仇世界的迅捷传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐光橙色旺卡，这是一头来自复仇世界的相当迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只法贝热旺卡，这是一头来自复仇世界的非常迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286808;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只神秘旺卡，这是一头来自复仇世界的极速传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286809;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色旺卡，这是一头来自复仇世界的迅捷传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286810;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐光绿色旺卡，这是一头来自复仇世界的相当迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286811;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瘟疫旺卡，这是一头来自复仇世界的非常迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286812;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只僵尸旺卡，这是一头来自复仇世界的极速传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286813;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只原始旺卡，这是一头来自复仇世界的迅捷传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286814;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐光原始旺卡，这是一头来自复仇世界的相当迅捷的传说坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286815;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹神秘威利，它是来自复仇世界的极速传说级坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286816;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹不朽威利，它是来自复仇世界的极速传说级坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286817;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一把哈利·波波特扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286818;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一把灵体哈利·波波特扫帚，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286819;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只纳普斯怪，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286820;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只祖拉克斯怪，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286821;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一把红色哈利·波波特扫帚，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286822;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一把蓝色哈利·波波特扫帚，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286823;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只天界奥林匹斯虎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286824;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翡翠奥林匹斯虎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286825;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只地狱奥林匹斯虎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286826;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗影奥林匹斯虎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286827;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只狂怒奥林匹斯虎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286828;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹暗影威利，它是来自复仇世界的极速传说级坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286829;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹万圣节威利，它是为烟鬼玩家准备的万圣节特殊快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286830;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只疯鱼，它是水下速度极快的坐骑。', `ToolTipChs` = '游泳速度提高 $s2%。' WHERE `ID` = 286831;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散阿莱斯的装甲刃豹，尽管身披重甲，速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286832;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散莉莎的装甲刃豹，尽管身披重甲，速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286833;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散铁尘的装甲刃豹，尽管身披重甲，速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286834;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散梅鲁斯的装甲刃豹，尽管身披重甲，速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286835;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散奥林匹斯巨刃豹，尽管身披重甲，速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286836;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头棕色驮山羊，是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286837;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头黑色驮山羊，是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286838;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头灰白驮山羊，是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286839;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色驮山羊，是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286840;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头肉桂色驮山羊，是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286842;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一枚特殊基帕里姆火箭，是一匹快速坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286843;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一枚同步大火箭，是一匹快速坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹幽灵战马，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286846;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹幽灵狼，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286847;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只加莱恩之子，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286848;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头流浪牦牛，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286849;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头Facebook巨熊，这是专为Facebook粉丝提供的快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头Twitter巨熊，这是专为Twitter粉丝提供的快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286851;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头黎明符文胡狼，这头坐骑受到诸神祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头荒野符文胡狼，这头坐骑受到诸神祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头风暴符文胡狼，这头坐骑受到诸神祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头月影符文胡狼，这头坐骑受到诸神祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头深渊符文胡狼，这头坐骑受到诸神祝福，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286860;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头死亡之翼奇美拉，这头坐骑被卡拉瑟赋予无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头红色旺卡，这是Vendetta世界中快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头辐光红色旺卡，这是Vendetta世界中相当快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头熔岩旺卡，这是Vendetta世界中非常快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286864;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头暮色旺卡，这是Vendetta世界中极其快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286865;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头黄色旺卡，这是Vendetta世界中快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286866;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头辐光黄色旺卡，这是Vendetta世界中相当快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286867;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头海盗旺卡，这是Vendetta世界中非常快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286868;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头掠夺者旺卡，这是Vendetta世界中极其快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286869;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头橙色旺卡，这是Vendetta世界中快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头辐光橙色旺卡，这是Vendetta世界中相当快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286871;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头法贝热旺卡，这是Vendetta世界中非常快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一头神秘旺卡，这是Vendetta世界中极其快速而传奇的飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹绿色旺卡，这是一匹来自Vendetta世界的快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹辐射绿色旺卡，这是一匹来自Vendetta世界的相当快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹瘟疫旺卡，这是一匹来自Vendetta世界的非常快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹僵尸旺卡，这是一匹来自Vendetta世界的极速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286877;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹原始旺卡，这是一匹来自Vendetta世界的快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286878;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹辐射原始旺卡，这是一匹来自Vendetta世界的相当快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286879;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹神秘旺卡，这是一匹来自Vendetta世界的非常快速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286880;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹不朽旺卡，这是一匹来自Vendetta世界的极速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286881;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹飞行暗影旺卡，这是一匹来自Vendetta世界的极速传说飞行坐骑。此坐骑仅可在外域或诺森德使用。', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286882;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安格拉什，血之利爪，此坐骑受玛戈克斯祝福，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安沙尔，永恒折磨，此坐骑受特莉菲娜祝福，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286884;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹大型黑色舞熊，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286885;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散奥林匹斯之魂，此坐骑由索尔丹在吸食恩德尔秘密花园的草药后创造，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286886;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散传说中的恩德尔神秘刃豹，此坐骑已在陨落堡垒中强化，拥有非凡的速度！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红宝石灵爪', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 286888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝灵爪', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 286889;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹圣伯万圣节，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286892;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹橙色万圣节蛛网烬，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286893;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹紫色万圣节蛛网烬，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286894;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹红色万圣节蛛网烬，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286895;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹黄色万圣节蛛网烬，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286896;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹绿色万圣节蛛网烬，这是一匹专为Fumetas玩家准备的万圣节极速特殊坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286897;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹圣伯圣诞节，这是一匹速度非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286898;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界飞马，这是一匹速度非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286899;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹红宝石飞马，这是一匹速度非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286900;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆圣诞老人的雪橇，这头坐骑拥有极速。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286907;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一片大麻叶，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286908;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个漂浮礼物，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286909;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个蔚蓝魔像，这是一头非常迅捷的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286910;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个土色魔像，这是一头非常迅捷的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286911;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个红玉魔像，这是一头非常迅捷的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286912;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个暗黑魔像，这是一头非常迅捷的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286913;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个Facebook便签，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286914;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个Twitter便签，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286915;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个漂浮笑话，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286916;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头驯服的驯鹿。会是鲁道夫吗？', `ToolTipChs` = '飞行速度提高 $s2%。' WHERE `ID` = 286918;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散索尔丹的苏格兰劣马，它极其迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散劣马之王，专为竞技场最顶尖的角斗士保留，这头坐骑拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286920;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泰坦神铁战狼', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 286921;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的一神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286922;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的二神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286923;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的三神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286924;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的四神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286925;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的五神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286926;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的六神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286927;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的七神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286928;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲一神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286929;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲二神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286930;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲三神龙，它非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲舒欣龙，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲云欣龙，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲龙欣龙，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286934;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的装甲智欣龙，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286935;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的阿莱克丝塔萨，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的阿莱克丝塔兹，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的阿莱克丝塔莎，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的泰蕾苟萨，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286939;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一根可骑乘的棍子！！，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286940;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一根可骑乘的棍子！！，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286941;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恐怖乌鸦，专为最顶尖的坐骑收藏家准备，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286942;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的筋斗云，专为集齐七颗龙珠的勇者准备，此坐骑速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286943;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的苏欣丘，速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286945;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可骑乘的科赞黄色赛车，是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286950;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可骑乘的科赞绿色赛车，是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286951;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可骑乘的科赞蓝色赛车，是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286952;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆可骑乘的科赞红色赛车，是一匹非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 286953;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散福亚的装甲刃豹，尽管身披铠甲，但速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286960;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头马克的巨兽，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286961;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只科恩的冲撞者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286962;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散沃尔塔克的装甲刃豹，尽管身披重甲，移动速度依然极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286963;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄大麻叶之刃，该坐骑移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286964;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散战争之煞，该坐骑移动速度惊人。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286965;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286966;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286967;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286968;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只冰蓝色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286969;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286970;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286971;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色其拉作战坦克，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286972;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散战斗之煞，该坐骑移动速度惊人。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286973;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286974;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286975;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286976;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只冰蓝色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286977;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286978;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286979;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色其拉毁灭者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286980;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪恶南瓜，该坐骑移动速度非常快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286983;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只熔核猎犬，该坐骑移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286984;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能熔核猎犬，该坐骑移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286985;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散达拉玛之盾，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286996;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散塔西斯之盾，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286997;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散秘法之盾，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286998;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散符文之盾，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 286999;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果粉碎娜迦，色彩斑斓但速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287000;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散涡轮圣诞老人，当圣诞老人不坐雪橇时，他就骑着它兜风。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散翡翠德拉诺塔布羊，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛瑙德拉诺塔布羊，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜石德拉诺塔布羊，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散琥珀德拉诺塔布羊，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287006;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散紫晶德拉诺塔布羊，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的旺卡拉托尔，这是一种极其迅捷且稀有的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287009;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散奥核之犬，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287010;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的曼塔·拉姆艾尔竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287011;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银河动力工程竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287012;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巴尔塔-特拉巴特竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凯扎尔-沃尔维克竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的法尔万与格洛特竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的JAK赛车竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287016;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的塞多·帕图竞速舱，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6曼塔·拉姆艾尔空中飞梭，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6银河动力工程空中飞梭，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287019;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6巴尔塔-特拉巴特空中飞梭，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6凯扎尔-沃尔维克空中飞梭，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6型空中竞速摩托（法尔万与格洛特版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287022;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6型空中竞速摩托（JAK赛车版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6型空中竞速摩托（塞多·帕尔图版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的74-Z型极速摩托（阿纳金版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的74-Z型极速摩托（欧比旺版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的74-Z型极速摩托（温杜版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的74-Z型极速摩托（阿索卡版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的74-Z型极速摩托（尤达版），其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的X-34型陆行飞梭，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287030;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的FC-20型极速摩托，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287031;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血怒雪人，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287032;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰怒雪人，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287033;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶怒雪人，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287034;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不知疲倦的戈隆幼崽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287035;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的壮硕戈隆幼崽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287036;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狂怒戈隆幼崽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287037;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨怪王子，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287038;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆圣诞飞车，当雪下得很大时，圣诞老人更喜欢得到妥善保护。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆圣诞高速赛车，当圣诞老人起床气很重时，他会用这辆破车。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线士兵战马。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287043;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线士官战马。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287044;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线中尉战马。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散前线将军战马。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287047;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线士兵座狼。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287048;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线士官座狼。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287049;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的前线中尉座狼。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头战争前线将军之狼。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287052;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头黑曜石碎世者，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287053;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头纳迪铁甲刃豹，专为竞技场最杰出的角斗士准备，此坐骑速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头雪花石膏鬣狗，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头沙漠鬣狗，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头苔原鬣狗，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头雷恩多雷陆行鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287062;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头邪能钢牙雷象，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287063;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头商队鬣狗，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287064;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的平息风语者，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287065;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的逆反风语者，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287066;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的暴怒风语者，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287067;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的狂怒风语者，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的蓝色巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287069;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287070;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黄色巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287071;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287072;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的腐朽巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287073;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的红色巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287074;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的天蓝巨型蟾蜍，其速度极快。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287075;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头无尽时光劫掠者，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287076;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散“铅弹”，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287077;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散“银弹”，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287078;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头装甲钢牙雷象，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287080;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头地狱猎犬，其速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287081;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一柄原始烈焰军刀，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287082;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的典狱长猎犬，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287085;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散泰瑞尔的天使战马，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287089;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只麦卡贡机械陆行鸟，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287091;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散霍格鲁斯，幸运之猪，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287097;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只潮汐冰风暴，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287099;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散小吵闹“恶作剧”，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287100;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散神真子，神圣护卫，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287103;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只邪能观察者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287104;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的国王的高贵战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287105;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只暗色装甲独角兽，这是一匹迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只狭隘装甲独角兽，这是一匹迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只蔚蓝装甲独角兽，这是一匹迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287109;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只深渊装甲独角兽，这是一匹迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只冰霜装甲独角兽，这是一匹迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹炽热装甲独角兽，这是一匹迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹地狱装甲巨型独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹邪能装甲巨型独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界装甲巨型独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹神圣装甲巨型独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹被诅咒的永恒蠕虫，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散Xokas的巨型大麻烟，波格特之父。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散奥特兰克狐狸，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹战争装甲巨型独角兽，这是一匹绝对迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹老骆驼，由于年迈，这是一匹非常缓慢的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只刺喉深潜者。记住一定要从背后骑乘，否则会被它夹住！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海德拉克斯，海拉之子。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只万圣节恶棍。这是2020年万圣节的特别迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287136;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只冥界蠕虫。这是2020年万圣节的特别迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287137;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只战争装甲三角龙。这是竞技场第二赛季的非常迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287141;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架天界秩序滑翔器。竞技场第2赛季的极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287144;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹库尔提拉斯装甲战马。竞技场第2赛季的极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287145;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只血爪装甲蝎。竞技场第2赛季的极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只玛卓克萨斯巨兽。暗影界的极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只玛卓克萨斯装甲巨兽。暗影界的极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散蒸汽鳞片焚化者，复仇者一周年纪念专属坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个噬渊元素。从帷幕之外被带到艾泽拉斯。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287150;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散基乌拉，拉斯之女。这是一匹极速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散诺比，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287163;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散先知狂怒风暴，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287177;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散先知炽燃风暴，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287178;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散影刃致命预兆，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287180;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散影刃厄运预兆，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287181;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散大法师奥术圆盘，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287186;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散大法师炽热圆盘，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287187;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散大法师寒冰圆盘，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散高阶祭司光誓搜寻者，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散高阶祭司神圣搜寻者，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287193;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散凯欧行星，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散弗利萨舱，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹黑色神庙小马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹绿色神庙小马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹紫色神庙小马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287226;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹红色神庙小马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹白色神庙小马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。水下速度提高 $s3%。' WHERE `ID` = 287228;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只科里奥隧道虫，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只豪华科里奥隧道虫，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散法贡，这是一匹非常快的坐骑。它会随季节变换颜色！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287231;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只阿斯塔罗斯之鼠，这是一匹非常迅捷的坐骑。注意角落！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散亡灵飞行战马“无敌”。此坐骑会根据你的骑术技能和所在区域变化。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287234;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹天界战马。此坐骑会根据你的骑术技能和所在区域变化。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一枚可骑乘的大型爱情火箭。此坐骑会根据你的骑术技能和所在区域变化。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287236;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散X-53型观光火箭。这匹双人坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287237;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝玉云端翔龙，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287238;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的砂鳞之子——砂鸣之鳞', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只索尔丹之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287241;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只米里奥之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只梅鲁斯之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只恩德尔之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287244;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只费提佐之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287245;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只斯坦之手，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑曜石灭杀蝠，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只宗师灭杀蝠，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只罪孽之跃灭杀蝠，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287250;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只罪孽噬魂者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287251;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只无缚噬魂者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只狂怒噬魂者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287255;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹蜜腹收割者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287263;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹亡者冰霜山羊，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287264;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹亡者海洋山羊，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287265;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹亡者毒液山羊，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287266;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散至尊魁麟。由一群吵闹且长相怪异的古鲁莫从潘达利亚的边境带来。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暖阳猫，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287271;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散凛冬冰猫，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287272;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹闪光踏云者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹暗影迷你独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287277;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹纯净迷你独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287278;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹金色迷你独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287279;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹冰霜迷你独角兽，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只吉兹莫，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只加兹莫，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只格兹莫，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只高兹莫，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只古兹莫，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287285;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散辉光寻星者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暴风雪蛮兽，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287287;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散寒冬蛮兽，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冬日梦魇，圣诞节专属坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的奥妮克希亚幼龙，非常迅捷。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287291;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头黑颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头蓝颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287293;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头棕颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头紫颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287295;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头红颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287296;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白颅秃鹫，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287297;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头月亮火箭，直接从《风暴英雄》中带来！', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287298;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头有翼守护者。这是一种极其迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287305;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头灵风骑士。这是一种极其迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头灵狮鹫。这是一种极其迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝腮鹦鹉，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿腮鹦鹉，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287310;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红腮鹦鹉，这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287311;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头装甲奇美拉。这是一种非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一匹超极速火箭坐骑！非常迅捷。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '一匹超极速火箭坐骑！非常迅捷。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287320;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头绿色战斗大黄蜂，非常迅捷。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287321;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色战斗大黄蜂，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色战斗大黄蜂，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287323;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只粉色战斗大黄蜂，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287324;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架F-70战斗机，速度极快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架F-80战斗机，速度极快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287326;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架F-90战斗机，速度极快。此坐骑可载2人。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287327;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架黑色族裔F-60，速度极快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架红男爵F-60，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287329;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架碧蓝珍珠F-60，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架凯蒂F-60，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架迷彩F-60，速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗影之龙。这是一头速度极快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287335;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只熔核之虫。这是一头速度极快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287336;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只装甲血龙。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287337;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散毛绒友谊狐狸坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的迦拉克隆之裔。速度极快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287339;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张阿拉丁飞毯。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287340;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑暗凤凰。这是一头速度极快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287342;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翠绿熊猫人凤凰。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗灰熊猫人凤凰。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只紫色熊猫人凤凰。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绯红熊猫人凤凰。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只巨型狮鹫龙。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287347;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只装甲巨型狮鹫龙。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287348;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只巨型狮鹫。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只装甲巨型狮鹫。这是一头速度非常快的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287350;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的烈焰角鹰兽。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287351;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只Twitch的装甲刃豹，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287354;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张法术火焰飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287355;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张暗纹飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287356;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张月布飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287357;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张伊利达雷飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287358;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张冰纹飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287359;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张华丽飞毯。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287360;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散皇家魁麟。这是一匹非常迅捷的飞行坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287361;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏之钥', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 287364;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散沙尔，骏马之王，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287365;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只奥利瑟拉的烈焰之爪。非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287366;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只疯狂的邪能之爪。非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287367;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗星虚空之爪。非常迅捷。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287368;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝宝石猎豹，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287375;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只翡翠猎豹，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287376;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只日曜石猎豹，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287378;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只紫晶猎豹，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287379;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散罗密欧的壮硕石化蜥蜴，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287380;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只仪祭刃豹，是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287381;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱情迅猛龙，这是一种快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287383;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只多情飞蛾，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱情蛮兽，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287385;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暮色刃翼，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287386;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只誓约火翼。这是一种极速坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只纯净闪光飞蛾，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287394;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗翼阿登飞蛾，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只闪亮丝蛾，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287396;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一张爱情飞毯。这是一种非常快速的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287401;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只棕色似鸡龙，这是一种快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287403;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色似鸡龙，这是一种快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287404;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝绿色似鸡龙，这是一种快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287405;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色似鸡龙，这是一种快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287406;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只深红刃翼，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287407;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只掠空刃翼，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287408;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只白化刃翼，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287409;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只凶暴刃翼，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287410;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只凶暴淤伤兽，这是一种快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287411;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色蛮兽，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287412;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头栗色蛮兽，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287413;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头掠地蛮兽，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287414;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能恐鸦，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287416;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烈焰恐鸦，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287417;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头高地蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287419;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头银色蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头日光蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头金色蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色似鸡龙，这是一匹快速坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287429;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头神之蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287430;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头丛林蛮兽，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287431;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪恶海德拉娜。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深海舞后海德拉莉娜。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑暗者特里鲁兹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的启迪者伊米艾尔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无瑕灵爪。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散爱心喵咪，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只天界滑翔者。这是竞技场第2赛季的速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷雾灵爪', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287447;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只大麻迅猛龙，速度极快', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287448;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只抽麻的喵喵，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的地狱火恐狼', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗色食麻者，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只赭色食麻者，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287452;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只食麻者，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287453;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只苍白食麻者，速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287454;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散麻行者，这是一种速度极快的坐骑。它会随季节变换颜色！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287455;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散麻游者，这是一种速度极快的坐骑。它会随季节变换颜色！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苔须', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一片牙买加叶子，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵愤怒之云，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵冰霜之云，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵快乐之云，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287461;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵哭泣之云，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287462;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵满足之云，这种坐骑速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散多纳泰罗，速度极快', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287470;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散米开朗基罗，速度极快', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287471;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散莱昂纳多，这是一头迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287472;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散拉斐尔，这是一头迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287473;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹雪花石膏色的雷翼。这是一头非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287474;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹雪花石膏色的风暴之爪。这是一头非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287475;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆废品投石车，这是一头非常迅捷的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287476;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头血色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头紫色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287478;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头肮脏的食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头粉色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287480;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头石榴石色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287481;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头苍白食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287482;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头灌木食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287483;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头暗色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287484;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头翠绿食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287485;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头微红食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287486;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287487;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头金色食尸虫。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287488;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的翠绿相位猎手，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287489;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头棕色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287490;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头绿色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287491;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头灰色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287492;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头橙色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287493;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头淡紫色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287494;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色小鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287495;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头苍白小麋鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287497;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头暗色小麋鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287498;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白色小麋鹿，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287499;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头黑色赞达拉迅猛龙宝宝，这是一头迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287501;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只蓝色赞达拉迅猛龙宝宝，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287502;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只红色赞达拉迅猛龙宝宝，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287503;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只白色赞达拉迅猛龙宝宝，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287504;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只天界小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287517;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只紫色小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287518;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只蓝色小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287519;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只绿色小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287520;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只红色小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287521;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一只白色小河马，这是一只快速坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287522;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆红色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287523;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆蓝色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287524;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆绿色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287525;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆紫色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆黄色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287527;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆天蓝色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆白色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一辆黑色赛车卡丁车，这是一只非常快速的坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的永恒烬鬃追猎者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只旺卡掘洞者，这是一头来自复仇世界的迅捷神话坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只疯狂三角龙，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287533;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暴怒三角龙，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287534;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只辐射三角龙，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287535;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只霉斑三角龙，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287536;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只冰霜三角龙，这头坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只伊利达雷猎手，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287538;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能伊利达雷猎手，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蔚蓝伊利达雷猎手，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只暗影伊利达雷猎手，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能刃豹，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能力量猎犬，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能能量猎犬，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能烈焰地狱火，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只墓穴潜伏者，这是一头迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287549;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只盛装迅猛龙，这是一头迅捷坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287550;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只跳跃寻血者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只失控的血怒者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界恶犬，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287558;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界僵尸恶犬，这是一头非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287559;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只碎冰地狱火，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287561;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散复仇，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287562;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只石灰石石像鬼，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287563;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只雪花石膏石像鬼，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287564;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只被残渣扭曲的死亡行者，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287566;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的辉光惧狼', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只泽瑞斯的监工，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只冒烟的余烬蠕虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散商队雷龙，这是一匹非常迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散艾里戈斯，十字路口的哨兵，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散阿萨罗斯，觉醒者，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287574;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散装甲拉希奥，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只塞满深渊精华的大蠕虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只塞满暗影精华的大蠕虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只塞满粉色精华的大蠕虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287582;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只塞满邪能精华的大蠕虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287583;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散普莉达的噬魂者，这是一匹非常迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287584;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只辉光雾行者，这是一匹非常迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287586;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只漫步的炽蓝仙野牡鹿，这是一匹非常迅捷的坐骑', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287588;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散一只甲壳化的泽瑞斯战马，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287589;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄符文刃，这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287592;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只深渊蠕虫，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287593;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只谜语爱好者的心能蠕虫，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287594;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一条深渊蛇，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一条纳沙塔尔血蛇，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的煞化灵爪。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一条安科安潮汐鳐，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一条艾萨里肿胀鳐，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只卡鲁亚克骨翼滑翔器，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只幼年猎鹰，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287606;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只胆汁色幼年猎鹰，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只淡蓝幼年猎鹰，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只淡红幼年猎鹰，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的冰霜原始虫。速度极快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑曜风暴钩爪。这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黑曜雷翼。这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色旺卡，这是来自复仇世界的迅捷神话坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色旺卡，这是来自复仇世界的迅捷神话坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只红色旺卡，这是来自复仇世界的迅捷神话坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只冒烟的余烬虫，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只风暴乌鸦，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能恶鬼，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只毒牙粉碎者，移动速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只风暴角泰利克斯，移动速度非常快。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆割草者全地形车，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287627;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只巨型格罗洛克。这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只割草者格罗洛克。这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287629;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹烈焰天马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287630;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹割草者天马，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一朵割草者之云，这匹坐骑拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287632;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只邪能灵魂扭曲者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287634;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的水獭雷蹄', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287635;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散乌索克，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287636;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散鲁道夫，这匹坐骑拥有极速。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287638;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散阿吉，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散厄尔戈，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散伊尔古，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散奥尔加，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散乌尔格，这是一匹非常快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆冬季雪橇。这是一匹非常快的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287645;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆圣诞雪橇。这是一匹非常快的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287646;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只愤怒融合体，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287651;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆嘟嘟小火车，作为玩具来说速度飞快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287657;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一个巴斯光年，作为玩具来说速度飞快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287658;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆欢乐小火车，作为玩具来说速度飞快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287660;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆爱心小火车，作为玩具来说速度飞快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287661;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆经典小火车，作为玩具来说速度飞快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287662;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆MGOD，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287663;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只尖刺潜地者。记得一定要从后面骑上去，否则会被它抓住！', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287664;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黎明先驱者阿沙达尔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 287665;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱心迷你沃金，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287666;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只装甲爱心沃金，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287667;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱心沃金，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只亵渎林地者，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱心鹦鹉，这是一匹非常迅捷的坐骑。', `ToolTipChs` = '地面速度提高 $s2%。' WHERE `ID` = 287672;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散翡翠·辉光先知，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287673;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只爱心穆通卡，这是来自文德塔世界的迅捷神话坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散普里达的角斗士黑曜石蛇龙，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散布鲁佐克·黑石之王的灰烬，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高${$w2}%。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287679;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散翔空灵狐坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287680;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暮色巡天者坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287681;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287682;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头天界符文胡狼，这头坐骑受到神祇祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287683;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头纯净符文胡狼，这头坐骑受到神祇祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287684;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头虚空符文胡狼，这头坐骑受到神祇祝福，拥有极速。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287685;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆暗黑定制机车，这是一辆速度极快的双人坐骑。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287686;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆58-B型机械坦克，这是一辆非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287687;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆75-G型机械坦克，这是一辆非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆50-R型机械坦克，这是一辆非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287689;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆57-B型机械坦克，这是一辆非常快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287690;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆战争机械坦克，这是一辆速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287691;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头金色幽灵虎，这是一头速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的雄伟天蓝孔雀。这是一头飞行坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头天界秘法刃豹，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头绯红秘法刃豹，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287695;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头白化秘法刃豹，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287696;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头凶猛迅猛龙，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287697;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头活力迅猛龙，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287698;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头异域迅猛龙，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287699;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头华丽迅猛龙，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287700;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头深渊战熊，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287701;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头阿卡菲战熊，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287702;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头凛冬战熊，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287703;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头极地战熊，这是一头速度极快的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287704;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头棕毛战熊，这是一头快速的坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287705;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的璀璨旭日孔雀。这是一头飞行坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287706;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的星夜暮光孔雀。这是一头飞行坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287707;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头天蓝寒冰行者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287710;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头奇妙飘须者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287711;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的钛战机。这是一头速度极快的飞行坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287712;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的TIE猎手。这是一种速度极快的飞行坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287713;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的TIE轰炸机。这是一种速度极快的飞行坐骑。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287714;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散阿纳金·天行者的截击机，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287715;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散欧比旺·克诺比的截击机，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287716;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆VectromTM22，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287717;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆VectromTM23，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287718;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散剃刀冠号，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287719;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架TIE战斗机，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287720;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一艘西斯渗透者，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287721;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架TIE低语者，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287722;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一架X翼战机，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287723;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一艘Lambda级穿梭机，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287724;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的塞布巴赛车艇，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287725;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的Xj-6空中飞车，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287726;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的塔图因版74-Z极速摩托，其速度无与伦比。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散噬渊追猎者，这头坐骑拥有惊人的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287728;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆塔扎维什货运滑翔器，这头坐骑拥有惊人的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆偷来的货运滑翔器，这头坐骑拥有惊人的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287734;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一辆白银货运滑翔器，这头坐骑拥有惊人的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287735;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的焰鬃恐狼', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287736;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头地狱火甲龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287741;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头冰雹甲龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 287742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散菲莱克，暗影烈焰，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287745;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散菲莱克，烈焰化身，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287746;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹邪能摩托车，速度极快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287747;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散巫妖王的摩托车，速度极快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287750;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迈达斯的摩托车，速度极快。', `ToolTipChs` = '移动速度提高 $s2%。' WHERE `ID` = 287751;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄红色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287752;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄蓝色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287753;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄青色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287754;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄紫色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287755;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄黄色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287756;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一柄绿色幽灵扫帚，速度极快。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287757;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散Pridda的黑暗龙鳞爬行者，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287760;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹缚霜冰龙，拥有无与伦比的速度。', `ToolTipChs` = '速度提高 $s2%。' WHERE `ID` = 287761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 287844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的移动速度提高$s2%。' WHERE `ID` = 291020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 300011;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你造成的周期性或引导伤害现在有$h%的几率诅咒目标，施加|cffffffff心灵腐烂|r.@s:560714:0@' WHERE `ID` = 300300;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '达到60点|cffcfa6ff疯狂|r时，你的伤害提高$573285s1%，持续$573285d。' WHERE `ID` = 300307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '力量提高$s1%。', `ToolTipChs` = '力量提高${$w1}%。' WHERE `ID` = 300382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '提高来自物品的护甲贡献 $s1%，并提高你的魔法抗性 ${$ppl2}。' WHERE `ID` = 300553;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '举起你的盾牌，在$d内反射下一个对你施放的有害法术。

激活时，被法术击中会恢复$500493s1点能量。', `ToolTipChs` = '反射下一个有害法术。' WHERE `ID` = 300927;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使生物的移动速度降低$303019s1%，持续$303038d。', `ToolTipChs` = '移动速度降低$303019s2%。' WHERE `ID` = 303051;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使目标的移动速度降低$312813s1%，持续$303038d。', `ToolTipChs` = '移动速度降低$312813s2%。' WHERE `ID` = 312850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使生物的移动速度降低$316813s1%，持续$303038秒。', `ToolTipChs` = '移动速度降低$316813s2%。' WHERE `ID` = 316850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使目标的移动速度降低$320813s1%，持续$303038d。', `ToolTipChs` = '移动速度降低$320813s2%。' WHERE `ID` = 320850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 343688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕下一块嫩龙鹰肉，喂给埃德温的暮光猎犬。' WHERE `ID` = 355164;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的子弹连体机甲外壳。' WHERE `ID` = 364104;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的子弹连体机甲外壳。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364105;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的子弹连体机甲外壳。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364106;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的子弹连体机甲外壳。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的子弹连体机甲外壳。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364109;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色硝基破烂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲联盟旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪钢旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲部落旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的吉兹莫旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。' WHERE `ID` = 364119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色翼旺卡。' WHERE `ID` = 364124;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色翼旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364125;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色翼旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364126;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色翼旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364127;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色翼旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364128;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色翼旺卡。' WHERE `ID` = 364129;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色翼旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色翼旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364131;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色翼旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364132;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色翼旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364133;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙色翼旺卡。' WHERE `ID` = 364134;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙色翼旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364135;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙色翼旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364136;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙色翼旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364137;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的橙色翅膀旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364138;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的R.D. 01极限火箭。' WHERE `ID` = 364139;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的R.D. 01极限火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364140;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的R.D. 01极限火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364141;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的R.D. 01极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364142;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的R.D. 01极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364143;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.L.D. 02极限火箭。' WHERE `ID` = 364144;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.L.D. 02极限火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364145;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.L.D. 02极限火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.L.D. 02极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.L.D. 02极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的B.L. 03极限火箭。' WHERE `ID` = 364149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的B.L. 03极限火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364150;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的B.L. 03极限火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364151;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的B.L. 03极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364152;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的B.L. 03极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364153;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的P.R.P. 04极限火箭。' WHERE `ID` = 364154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的P.R.P. 04极限火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364155;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的P.R.P. 04极限火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364156;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的P.R.P. 04极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364157;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的P.R.P. 04极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364158;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.R. 05极限火箭。' WHERE `ID` = 364159;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.R. 05极限火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.R. 05极限火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364161;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.R. 05极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364162;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的G.R. 05极限火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364163;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色鳄鱼', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364164;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光鳄鱼', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364165;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的午夜鳄鱼', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364166;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的风蚀鳄鱼', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364167;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的憎恶之鸭。' WHERE `ID` = 364168;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的憎恶之鸭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364169;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的憎恶之鸭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364170;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的憎恶之鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364171;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的憎恶之鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364172;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色鸭。' WHERE `ID` = 364173;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色鸭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色鸭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364175;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色鸭子。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364176;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色鸭子。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364177;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翠河鸭。' WHERE `ID` = 364178;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翠河鸭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364179;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翠河鸭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364180;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翠河鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364181;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翠河鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364182;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海沫鸭。' WHERE `ID` = 364183;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海沫鸭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364184;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海沫鸭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364185;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海沫鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364186;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海沫鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364187;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的日光鸭。' WHERE `ID` = 364188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的日光鸭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364189;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的日光鸭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364190;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的日光鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364191;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的日光鸭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的幸运月火箭。' WHERE `ID` = 364193;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的幸运月火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364194;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的幸运月火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364195;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的幸运月火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364196;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的幸运月火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝宝石火箭。' WHERE `ID` = 364198;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝宝石火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364199;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝宝石火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝宝石火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝宝石火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翡翠火箭。' WHERE `ID` = 364203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翡翠火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翡翠火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翡翠火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的翡翠火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的可爱粉色火箭。' WHERE `ID` = 364208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的可爱粉色火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364209;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的可爱粉色火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的可爱粉色火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的可爱粉色火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色月亮火箭。' WHERE `ID` = 364213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色月亮火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色月亮火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色月亮火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色月亮火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市火箭。' WHERE `ID` = 364218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市火箭。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市火箭。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市火箭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的跳跃回收机器人塔克因', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的抛光跳跃回收机器人塔克因', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的跳跃锈蚀机器人塔克因', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔能机甲头颅。' WHERE `ID` = 364226;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔能机甲头颅。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔能机甲头颅。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364228;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔能机甲头颅。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔能机甲头颅。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的愤怒魔能机甲头颅。' WHERE `ID` = 364231;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的愤怒魔能机甲头颅。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的愤怒魔能机甲头颅。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364233;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的愤怒魔能机甲头颅。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364234;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的愤怒魔能机甲头颅。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不稳定A.B.Y.S.S平台。' WHERE `ID` = 364236;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不稳定A.B.Y.S.S平台。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364237;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不稳定A.B.Y.S.S平台。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364238;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不稳定A.B.Y.S.S平台。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364239;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的不稳定A.B.Y.S.S平台。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的经典玩具火车', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364241;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星际玩具火车', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的火焰玩具火车', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阳光玩具火车', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364244;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泡泡糖玩具火车', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364245;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的煤炭玩具火车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的潜行影牙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色潜行影牙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红潜行影牙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364249;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你心爱的远古君王迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364250;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364251;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的小玩意徽章帽。' WHERE `ID` = 364252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的小玩意徽章帽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364253;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的小玩意徽章帽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364254;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的小玩意徽章帽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364255;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的小玩意徽章帽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364256;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大魔法阿扎尔集市门票。' WHERE `ID` = 364257;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大魔法阿扎尔集市门票。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364258;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大魔法阿扎尔集市门票。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364259;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大魔法阿扎尔集市门票。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大魔法阿扎尔集市门票。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364261;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪电充能之云。' WHERE `ID` = 364262;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪电充能之云。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364263;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪电充能之云。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364264;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪电充能之云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364265;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪电充能之云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364266;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的低语雪云。' WHERE `ID` = 364267;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的低语雪云。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364268;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的低语雪云。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364269;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的低语雪云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的低语雪云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364271;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金雨云。' WHERE `ID` = 364272;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金雨云。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金雨云。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364274;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金雨云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364275;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金雨云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364276;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忧郁雨云。' WHERE `ID` = 364277;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忧郁雨云。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364278;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忧郁雨云。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364279;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忧郁雨云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忧郁雨云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁之云。' WHERE `ID` = 364282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁之云。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁之云。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁之云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364285;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁之云。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的粉晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364287;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炭晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天青晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364290;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的棕褐晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364291;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠玉晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银白晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364293;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红宝石晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364295;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石晶蜗牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364296;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪亮潮水钳。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364297;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的潮水钳。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364298;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的酿酒桶。', `ToolTipChs` = '移动速度提高${$w2}%' WHERE `ID` = 364299;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的乌木怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364300;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天蓝怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364301;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的柠檬怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364302;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364303;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364304;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深红怨毒青蛙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364305;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的跳跃游乐机器人托金。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的跳跃阿扎尔机器人托金。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的艾泽拉菲反重力办公室。' WHERE `ID` = 364343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的艾泽拉菲反重力办公室。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的艾泽拉菲反重力办公室。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的艾泽拉菲反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的艾泽拉菲反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364347;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的精制反重力办公室。' WHERE `ID` = 364348;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的精良反重力办公室。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的精良反重力办公室。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364350;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的精良反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364351;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的精良反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364352;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的锈蚀反重力办公室。' WHERE `ID` = 364353;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的锈蚀反重力办公室。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364354;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的锈蚀反重力办公室。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364355;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的锈蚀反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364356;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的锈蚀反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364357;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔奢华反重力办公室。' WHERE `ID` = 364358;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔奢华反重力办公室。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364359;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔奢华反重力办公室。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364360;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔奢华反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364361;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔奢华反重力办公室。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364362;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿翼旺卡。' WHERE `ID` = 364394;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿翼旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿翼旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364396;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿翼旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364397;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿翼旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364398;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄翼旺卡。' WHERE `ID` = 364399;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄翼旺卡。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364400;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄翼旺卡。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364401;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄翼旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364402;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄翼旺卡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364403;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空遁逃兽。' WHERE `ID` = 364430;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空遁逃兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 364431;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空遁逃兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 364432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空遁逃兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空遁逃兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹亡灵战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹亡灵军马作为坐骑。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹亡灵战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹亡灵军马作为坐骑。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的米舒。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364443;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的迅捷蛮鬃。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空鼠。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364445;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的变异虚空鼠。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空实验鼠。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364447;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的被奴役的嵌合胚胎。' WHERE `ID` = 364448;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的被奴役的变异嵌合胚胎。' WHERE `ID` = 364449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的被奴役的剧毒嵌合胚胎。' WHERE `ID` = 364450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色集市雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的棕色博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364452;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364453;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的粉色博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364454;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364455;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的机械博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的白色博览会雏鸟。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的草本花卉蜗牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的白化花卉蜗牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364461;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暮色花卉蜗牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364462;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的秋色花卉蜗牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精三轮车。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364464;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮增压地精三轮车。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364465;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精竞速舱。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364466;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的宝藏提取器G-774。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364467;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的巨型宝藏提取器G-3000。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364468;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的食肉藤蔓插枝。' WHERE `ID` = 364470;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的食肉藤蔓插枝。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364471;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的食肉藤蔓插枝。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364472;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364473;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364474;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的苍白食肉藤蔓插枝。' WHERE `ID` = 364475;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的苍白食肉藤蔓插枝。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364476;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的苍白食肉藤蔓插枝。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的苍白食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364478;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的苍白食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蔚蓝食肉藤蔓插枝。' WHERE `ID` = 364480;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蔚蓝食肉藤蔓插枝。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364481;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蔚蓝食肉藤蔓插枝。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364482;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蔚蓝食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364483;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蔚蓝食肉藤蔓插枝。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364484;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绯红食肉藤蔓插枝。' WHERE `ID` = 364485;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绯红食肉藤蔓插枝。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364486;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的赤红噬肉切割者', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364487;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的赤红噬肉切割者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364488;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的赤红噬肉切割者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364489;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力' WHERE `ID` = 364490;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364491;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364492;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364493;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364494;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力' WHERE `ID` = 364495;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364496;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364497;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364498;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空暗影之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364499;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空之力' WHERE `ID` = 364500;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空之力', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364501;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空之力', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364502;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364503;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空之力', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364504;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的微型军团战舰' WHERE `ID` = 364505;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的微型军团战舰', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364506;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的微型军团战舰', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364507;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的微型军团战舰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364508;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的微型军团战舰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364509;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色幽灵鸭' WHERE `ID` = 364510;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色幽灵鸭', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364511;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色幽灵鸭', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364512;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364513;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364514;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的银色幽灵鸭' WHERE `ID` = 364515;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的银色幽灵鸭', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364516;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的银色幽灵鸭', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364517;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的银色幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364518;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的银色幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364519;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的青铜幽灵鸭' WHERE `ID` = 364520;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的青铜幽灵鸭', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364521;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的青铜幽灵鸭', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364522;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的青铜幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364523;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的青铜幽灵鸭', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364524;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精超音速反应堆' WHERE `ID` = 364525;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精超音速反应堆', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精超音速反应堆', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364527;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精超音速反应堆', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的地精超音速反应堆', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色地精空中推进器' WHERE `ID` = 364530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色地精空中推进器', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色地精空中推进器', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364533;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364534;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精空中推进器' WHERE `ID` = 364535;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精空中推进器', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364536;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精空中推进器', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364538;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色地精空中推进器' WHERE `ID` = 364540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色地精空中推进器', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色地精空中推进器', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364543;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364544;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色地精空中推进器' WHERE `ID` = 364545;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色地精空中推进器', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色地精空中推进器', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的绿色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364549;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精空中推进器' WHERE `ID` = 364550;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精空中推进器', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364551;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精空中推进器', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364552;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364553;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精空中推进器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364554;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的废弃空中载具：X系列' WHERE `ID` = 364555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的废弃空中载具：X系列', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的废弃空中载具：X系列', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364557;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的废弃空中载具：X系列', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364558;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的废弃空中载具：X系列', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364559;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定黑色火箭导弹' WHERE `ID` = 364560;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定黑色火箭导弹', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364561;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定黑色火箭导弹', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364562;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定黑色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364563;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定黑色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364564;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定蓝色火箭导弹' WHERE `ID` = 364565;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定蓝色火箭导弹', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364566;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定蓝色火箭导弹', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定蓝色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定蓝色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定绿色火箭导弹' WHERE `ID` = 364570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定绿色火箭导弹', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定绿色火箭导弹', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定绿色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定绿色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364574;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定紫色火箭导弹' WHERE `ID` = 364575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定紫色火箭导弹', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定紫色火箭导弹', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364577;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定紫色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364578;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定紫色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹' WHERE `ID` = 364580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364582;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364583;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364584;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹' WHERE `ID` = 364585;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364586;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364587;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364588;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的不稳定红色火箭导弹', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364589;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的集市鞭炮' WHERE `ID` = 364590;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的集市鞭炮', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364591;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的集市鞭炮', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364592;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的集市鞭炮', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364593;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的集市鞭炮', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364594;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的封装虚空宝珠' WHERE `ID` = 364595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的封装虚空宝珠', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的封装虚空宝珠', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的封装虚空宝珠', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的封装虚空宝珠', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战斗飞艇' WHERE `ID` = 364600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战斗飞艇', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364601;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战斗飞艇', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战斗飞艇', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364603;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战斗飞艇', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的奢华地精战斗巡洋舰' WHERE `ID` = 364605;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的奢华地精战斗巡洋舰', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364606;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的奢华地精战斗巡洋舰', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的奢华地精战斗巡洋舰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的奢华地精战斗巡洋舰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色侏儒地形改造器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色侏儒地形改造器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的红色地精地形改造器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黄色地精地形改造器', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮蓝色地精冲浪板' WHERE `ID` = 364614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮蓝色地精冲浪板', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮蓝色地精冲浪板', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮蓝色地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮蓝色地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮绿色地精冲浪板' WHERE `ID` = 364619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮绿色地精冲浪板', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的涡轮绿色地精冲浪板', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮绿皮地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮绿皮地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮红皮地精冲浪板' WHERE `ID` = 364624;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮红皮地精冲浪板', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮红皮地精冲浪板', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364626;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮红皮地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364627;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮红皮地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮象牙白地精冲浪板' WHERE `ID` = 364629;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮象牙白地精冲浪板', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364630;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮象牙白地精冲浪板', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮象牙白地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364632;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的涡轮象牙白地精冲浪板', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364633;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高${$W3}%。]' WHERE `ID` = 364648;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。' WHERE `ID` = 364649;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 364650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 364651;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高$s3%]。' WHERE `ID` = 364652;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散糖果直升机。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高${$W3}%。]' WHERE `ID` = 364653;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的生锈圆锯切割者' WHERE `ID` = 364688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的生锈圆锯切割者', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364689;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的生锈圆锯切割者', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364690;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的生锈圆锯切割者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364691;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的生锈圆锯切割者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的艾泽尔博览会圆锯切割者' WHERE `ID` = 364693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的艾泽尔博览会圆锯切割者', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 364694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和取消召唤你的艾泽尔博览会圆锯切割者', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364695;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市电锯撕裂者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364696;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿扎尔集市电锯撕裂者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364697;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徽记红旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的青色旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364779;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赭色旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364782;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色旺卡。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364783;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364830;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的愤怒魔能战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364831;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364832;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔钢蜘蛛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364833;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的愤怒魔钢蜘蛛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364834;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能辉晶蜥蜴', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364835;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能乌鸦' WHERE `ID` = 364836;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能乌鸦', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364837;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能乌鸦', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364838;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能乌鸦', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364839;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的魔能乌鸦', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364840;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空双足飞龙' WHERE `ID` = 364843;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空双足飞龙', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的虚空双足飞龙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364845;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空双足飞龙', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364846;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空双足飞龙', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364847;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空蝙蝠' WHERE `ID` = 364848;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空蝙蝠', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364849;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空蝙蝠', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空蝙蝠', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364851;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空蝙蝠', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364852;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空角鹰兽' WHERE `ID` = 364853;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空角鹰兽', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空角鹰兽', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空角鹰兽', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空角鹰兽', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空狮鹫' WHERE `ID` = 364858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空狮鹫', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空狮鹫', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364860;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空狮鹫', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空狮鹫', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色折磨者' WHERE `ID` = 364863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色折磨者', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364864;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色折磨者', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364865;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色折磨者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364866;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色折磨者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364867;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空夜行兽' WHERE `ID` = 364868;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空夜行兽', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364869;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空夜行兽', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空夜行兽', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364871;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空夜行兽', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空翼龙' WHERE `ID` = 364873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空翼龙', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空翼龙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空翼龙', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲虚空翼龙', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364877;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的光行者', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364882;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暗井凤凰' WHERE `ID` = 364884;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暗井凤凰', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 364885;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暗井凤凰', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 364886;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暗井凤凰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的暗井凤凰', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364941;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364942;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364943;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364944;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364945;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364946;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影灼烧战牦牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364947;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364948;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰角高山山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364949;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364950;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364951;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364952;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364953;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364954;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 364955;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364956;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364957;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364958;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364959;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364960;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364961;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364962;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364963;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364964;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364965;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364966;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364967;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364968;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364969;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364970;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364971;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364972;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364973;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364974;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364975;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364976;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364977;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364978;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364979;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364980;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364981;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364982;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364983;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364984;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364985;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364986;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364987;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364989;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364990;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364991;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364992;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364993;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364994;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364995;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364996;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364997;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364998;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 364999;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365000;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365001;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365006;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365008;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365009;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的远古灵魂行者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365010;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的奇美拉胚胎。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 365023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的奇美拉胚胎。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 365024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的奇美拉胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的奇美拉胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的变异奇美拉胚胎。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 365027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的变异奇美拉胚胎。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 365028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的变异奇美拉胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的变异奇美拉胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365030;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的毒性奇美拉胚胎。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 365031;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的被奴役的毒性奇美拉胚胎。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 365032;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的被征服的剧毒嵌合体胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365033;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的被征服的剧毒嵌合体胚胎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365034;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰黑色战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰海湾战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰栗色战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰灰色战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰帕洛米诺战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰苍白战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰花斑战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰黑白花战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰深色海湾战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰白色战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365209;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装饰亡灵战马', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的午夜骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的棕色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的海湾骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装甲骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的白色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的赭色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的炭色骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的黑色装甲牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的午夜装甲牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的棕色装甲牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的枣红装甲牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的装甲骑乘牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365226;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的蓝色装甲牦牛', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的白色装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365228;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的栗色装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的金色装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的赭色装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365231;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的炭色装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365233;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德黑色山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365234;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德斑点山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德白色山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365236;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德红色山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365237;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德栗色山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365238;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德苍白山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365239;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德黑色战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365241;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德斑点战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德白色战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德红色战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365244;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德栗色战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365245;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的斯卡迪尔德苍白战斗山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的无翼狮鹫', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365249;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365250;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365251;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365253;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的黑铁装甲牦牛', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365254;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的亡灵装甲战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365255;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的冬山羊', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365256;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的午夜黑色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365257;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的枣红色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365258;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的栗色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365259;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的灰色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的帕洛米诺战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365261;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的苍白色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365262;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的花斑战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365263;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的杂色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365264;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的深枣色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365265;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的白色战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365266;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的亡灵战马', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365267;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365285;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365287;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365290;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365291;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365293;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365295;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365296;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365297;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的达卡莱战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365298;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365299;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫晶战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365300;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的象牙战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365301;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365302;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赭色战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365303;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶牙战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365304;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的夜斑战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365305;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尘牙战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365306;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的风暴皮战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜影战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烬牙战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的毒皮战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365310;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的疫病战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365311;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的负伤疫牙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365312;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365314;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365320;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365321;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365323;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365324;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365326;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365327;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战争巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的钴蓝冰川巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365329;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘虚空巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的象牙战斗巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的夜影巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的地怒巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365333;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365334;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影斑点巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365335;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰沙巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365336;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的钢铁风暴巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365337;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雾霜巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血火巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365339;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的毁灭恶煞巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365340;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的疫病感染巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365341;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战痕巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365342;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川牙战豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365347;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的[PH]', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365348;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜咬巡猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '绑定至莫格维娜的意志', `ToolTipChs` = '受缚于莫格维娜的意志' WHERE `ID` = 365384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉彩变色龙', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365406;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的电子动画装置' WHERE `ID` = 365419;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的电子动画装置', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%].' WHERE `ID` = 365420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的电子动画装置', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 365421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的电子动画装置', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的电子动画装置', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 365423;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦' WHERE `ID` = 365426;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '$?s91774[使地面速度提高${$w2}%。使飞行速度提高310%。][使地面速度提高${$w2}%。使飞行速度提高280%。]' WHERE `ID` = 365427;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使地面速度提高${$w2}%。使飞行速度提高${$w3}%。' WHERE `ID` = 365428;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365429;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365430;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦' WHERE `ID` = 365431;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '$?s91774[使地面速度提高${$w2}%。使飞行速度提高310%。][使地面速度提高${$w2}%。使飞行速度提高280%。]' WHERE `ID` = 365432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使地面速度提高${$w2}%。使飞行速度提高${$w3}%。' WHERE `ID` = 365433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦' WHERE `ID` = 365436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '$?s91774[使地面速度提高${$w2}%。使飞行速度提高310%。][使地面速度提高${$w2}%。使飞行速度提高280%。]' WHERE `ID` = 365437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使地面速度提高${$w2}%。使飞行速度提高${$w3}%。' WHERE `ID` = 365438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能乌鸦', `ToolTipChs` = '使速度提高${$w2}%。' WHERE `ID` = 365440;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影灼烧矿车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 365450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烬深矿车。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泰坦深掘矿车。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 365452;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '奖励250枚飞升符文。

4枚银质战争印记可升级为1枚金质战争印记。', `ToolTipChs` = '奖励250枚飞升符文。' WHERE `ID` = 413116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '奖励1000枚飞升符文。', `ToolTipChs` = '奖励1000枚飞升符文。' WHERE `ID` = 413117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 443688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 498614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 498615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 498616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 498617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 498619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散此坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 498620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的华丽飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 498631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的华丽飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498632;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的华丽飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 498633;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的华丽飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498634;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498635;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498636;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的飞毯坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498637;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭X-TREME坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498638;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭X-TREME坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭X-TREME坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭X-TREME坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散一匹可骑乘的X-51虚空火箭坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498645;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498646;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498647;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498648;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498649;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498651;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498652;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498653;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498654;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498655;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498656;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷蓝色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498657;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷蓝色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498658;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷蓝色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498659;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷蓝色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498660;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的雪白狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498661;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的雪白狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498662;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的雪白狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498663;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的暗黑狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498664;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的暗黑狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498665;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的暗黑狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498666;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的金色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498667;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的金色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的金色狮鹫坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黄褐色双足飞龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498670;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黄褐色双足飞龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498671;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黄褐色双足飞龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498672;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的蓝色双足飞龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498673;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的蓝色双足飞龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的蓝色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498679;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498680;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498681;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷红色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498682;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498683;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498684;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498685;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷绿色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498686;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷黄色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498687;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷黄色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷黄色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498689;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷黄色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498690;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498691;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷紫色风蛇坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498695;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498696;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498697;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的绿色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498698;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498699;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498700;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498701;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的紫色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498702;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的红色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498703;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的红色灵翼幼龙坐骑。这是一头非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498704;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的红色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498705;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的红色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498706;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的银色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498707;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的银色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498708;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的银色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498709;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的银色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498710;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498711;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498712;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498713;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的蓝色骑乘虚空鳐坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498714;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498715;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498716;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498717;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498718;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的翠绿灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498719;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的翠绿灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498720;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的翠绿灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498721;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的翠绿灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498722;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498723;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498724;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498725;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的紫色灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498726;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的钴蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的钴蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498728;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的钴蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498729;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的钴蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498730;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的天蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的天蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的天蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498733;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的天蓝灵翼幼龙坐骑。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498734;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黑色虚空幼龙坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498735;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黑色虚空幼龙坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498736;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黑色虚空幼龙坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498737;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的黑色虚空幼龙坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498738;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的凤凰。这是一种极其快速的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。

这是一款极其稀有的坐骑，由凯尔萨斯以1%的几率掉落！' WHERE `ID` = 498739;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的凤凰。这是一种极其快速的坐骑。

这是一只极其稀有的坐骑，由凯尔萨斯以1%的掉落几率获得！', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。

这是一款极其稀有的坐骑，由凯尔萨斯以1%的几率掉落！' WHERE `ID` = 498740;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的凤凰。这是一种极其快速的坐骑。

这是一只极其稀有的坐骑，由凯尔萨斯以1%的掉落几率获得！', `ToolTipChs` = '移动速度提高${$w2}%。

这是一款极其稀有的坐骑，由凯尔萨斯以1%的几率掉落！' WHERE `ID` = 498741;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的凤凰。这是一种极其快速的坐骑。

这是一只极其稀有的坐骑，由凯尔萨斯以1%的掉落几率获得！', `ToolTipChs` = '移动速度提高${$w2}%。

这是一款极其稀有的坐骑，由凯尔萨斯以1%的几率掉落！' WHERE `ID` = 498742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的塞纳里奥作战角鹰兽坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498757;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的塞纳里奥作战角鹰兽坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498758;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的塞纳里奥作战角鹰兽坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498759;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的塞纳里奥作战角鹰兽坐骑。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498760;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498785;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498786;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498787;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 498788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 498790;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 498791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 498792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 498793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498794;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 498796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 498801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 498802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 498803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 498805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 498806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。该坐骑通过同时完成铁人模式和噩梦模式挑战获得！' WHERE `ID` = 499161;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。该坐骑通过同时完成铁人模式和噩梦模式挑战获得！' WHERE `ID` = 499162;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。完成钢铁之躯与梦魇模式双重挑战即可获得此坐骑！' WHERE `ID` = 499163;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499164;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499165;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 499166;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499167;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 499168;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499169;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499170;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499171;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499172;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 499173;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499175;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499176;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499177;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 499178;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499179;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499180;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499181;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 499182;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 499183;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499184;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 499185;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499186;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499187;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499189;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499190;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499191;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499193;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499194;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499195;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499196;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499198;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499199;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499209;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499566;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499574;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499577;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499578;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499582;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499583;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499584;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499585;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冰霜战马。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499601;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冰霜战马。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为“英勇战马”的坐骑。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499603;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为“英勇战马”的坐骑。此坐骑会根据你的骑术技能和所在位置改变外观。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或狞笑掠夺者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499605;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散狞笑掠夺者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499606;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499624;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499626;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499627;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499629;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499630;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499632;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499633;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499634;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499635;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499636;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499637;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499638;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499645;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499646;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499647;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499648;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499649;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499651;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499652;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499653;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499654;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499655;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499656;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499657;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499658;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499659;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499660;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499661;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499662;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499670;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的灰色骑乘牦牛。

“骑乘牦牛经过培育，比同类更纤细、更敏捷。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499671;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的灰色骑乘牦牛。

“骑乘牦牛经过培育，比同类更纤细、更敏捷。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499672;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的灰色骑乘牦牛。

"骑乘牦牛经过培育，比它们的同类更苗条、更敏捷。"' WHERE `ID` = 499673;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的掠食血眼枭。

“这些凶猛的杂食动物大量食用生红浆果，从而获得了独特的眼睛颜色。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的掠食血眼枭。

“这些凶猛的杂食动物大量食用生红浆果，从而获得了独特的眼睛颜色。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的掠食血眼鸦。

"这些凶猛的杂食动物吞食大量新鲜红莓，因而获得了独特的眼睛颜色。"' WHERE `ID` = 499676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿锐爪枭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿锐爪枭。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿尖爪龙鹰。' WHERE `ID` = 499679;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉煌恐喙鸟。

“这些看似凶猛实则协同作战的野兽，其闪亮的皮毛旨在迷惑和扰乱猎物。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499680;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉煌恐喙鸟。

“这些看似凶猛实则协同作战的野兽，其闪亮的皮毛旨在迷惑和扰乱猎物。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499681;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪光恐喙鸟。

"这些看似凶猛、行动协调的野兽拥有闪亮毛皮，旨在迷惑和扰乱猎物。"' WHERE `ID` = 499682;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪羽猎手。

“能够隐藏在雾墙中等待猎物靠近，然后一跃而起，用利爪将其撕开。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499683;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪羽猎手。

“能够隐藏在雾墙中等待猎物靠近，然后一跃而起，用利爪将其撕开。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499684;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪羽猎手。

"能够在雾霭中潜藏直至猎物靠近，随后抬爪一跃将其撕开。"' WHERE `ID` = 499685;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的清醒的梦魇。

“骑乘此坐骑时，你的思绪常飘向远方。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499686;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的清醒的梦魇。

“骑乘此坐骑时，你的思绪常飘向远方。”', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499687;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的清醒梦魇。

"骑乘该坐骑时，你的思绪常会飘向远方。"' WHERE `ID` = 499688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 499756;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名可获得此坐骑。' WHERE `ID` = 499757;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 499758;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499759;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1或2v2排行榜中位列前十即可获得此坐骑。' WHERE `ID` = 499760;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1或2v2排行榜中位列前十即可获得此坐骑。' WHERE `ID` = 499761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '此坐骑通过在PvP赛季（经典）结束时，位列1v1或2v2排行榜前十名获得。' WHERE `ID` = 499762;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499764;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499765;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499766;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499770;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499771;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499773;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499779;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499782;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499783;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499784;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499785;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499786;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499787;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499788;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散混沌符文剑刃豹。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499793;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散混沌符文剑刃豹。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499794;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狐族伙伴。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499795;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狐族伙伴。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499796;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瓦拉加尔风暴之翼。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499797;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瓦拉加尔风暴之翼。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499798;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色狐族伙伴。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499799;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色狐族伙伴。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。完成坚定挑战即可获得此坐骑！' WHERE `ID` = 499800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界机甲。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 499801;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界机甲。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 499802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜碎界者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜碎界者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G.M.O.D。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G.M.O.D。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499808;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499809;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499810;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499811;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499812;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗影邪能猎犬。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499813;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗影邪犬。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499814;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散诅咒战马。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499815;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散诅咒战马。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499816;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂猎犬。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499817;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂猎犬。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499818;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散秘法刃豹。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 499819;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散秘法刃豹。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 499820;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499821;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499822;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499823;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的棕色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499824;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的棕色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499825;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的棕色骑乘骆驼。' WHERE `ID` = 499826;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的褐色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499827;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的褐色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499828;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的褐色骑乘骆驼。' WHERE `ID` = 499829;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的灰色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499830;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的灰色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499831;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的灰色骑乘骆驼。' WHERE `ID` = 499832;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的白色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499833;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的白色骑乘骆驼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499834;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的白色骑乘骆驼。' WHERE `ID` = 499835;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的格鲁普斯仆从。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499836;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的格鲁普斯仆从。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 499837;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的怒之煞小跟班。' WHERE `ID` = 499838;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的凶残白色骨马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499839;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的凶残白色骨马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499840;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶残白骨战马（白色）。' WHERE `ID` = 499841;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499842;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499843;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499845;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499846;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499847;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499848;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499849;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499851;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499852;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499853;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 499859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石皮角鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499860;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石皮角鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石皮长者角鹿。' WHERE `ID` = 499862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的凶恶黑色骨马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的凶恶黑色骨马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499864;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶残白骨战马（黑色）。' WHERE `ID` = 499865;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶恶黑色作战刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499866;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶恶黑色作战刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499867;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的凶残黑色战刃豹。' WHERE `ID` = 499868;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G.M.O.D。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499869;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G.M.O.D。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G.M.O.D.。' WHERE `ID` = 499871;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只黄色沼泽跳跃者。' WHERE `ID` = 499874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只绿色沼泽跳跃者。' WHERE `ID` = 499877;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499878;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝色沼泽跳跃者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499879;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只蓝色沼泽跳跃者。' WHERE `ID` = 499880;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的沙色夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499881;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的沙色夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499882;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的沙色夜刃豹。' WHERE `ID` = 499883;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的赭色夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499884;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的赭色夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499885;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的赭色夜刃豹。' WHERE `ID` = 499886;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的受惊科多兽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的受惊科多兽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的惊恐科多兽。' WHERE `ID` = 499889;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的卡多雷夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499890;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的卡多雷夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499891;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的卡多雷夜刃豹。' WHERE `ID` = 499892;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑爪。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499893;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑爪。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499894;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑爪。' WHERE `ID` = 499895;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的清风骏马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499902;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的清风骏马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499903;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的逐风骏马。' WHERE `ID` = 499904;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石作战鬣狗。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499905;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石战鬣狗。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499906;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石战鬣狗。' WHERE `ID` = 499907;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的迅捷幽灵虎。这是一种非常快速的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499909;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可骑乘的幽灵虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499910;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲幽灵虎。', `ToolTipChs` = '速度提高$s2%。' WHERE `ID` = 499911;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头装甲迅捷幽灵虎。这是一种非常快速的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 499912;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜碎界者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499915;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜碎界者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499916;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑曜石灭世者。' WHERE `ID` = 499917;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只嗜血恐鳄。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只嗜血恐鳄。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499920;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只嗜血吞噬鳉。' WHERE `ID` = 499921;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡和平卫士。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499922;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡和平卫士。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499923;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。' WHERE `ID` = 499924;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天蓝机甲。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499925;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天蓝机甲。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499926;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天穹掠行者。' WHERE `ID` = 499927;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只皇家金鱼草。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499928;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只皇家金鱼草。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499929;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只皇家捕蝇草龙。' WHERE `ID` = 499930;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色狐崽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色狐崽。', `ToolTipChs` = '移动速度提高${$w2}%。完成“坚定挑战”即可获得此坐骑！' WHERE `ID` = 499932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只金色狐族伙伴。' WHERE `ID` = 499933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄壮商队雷龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499935;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄壮商队雷龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的重型商队雷龙。' WHERE `ID` = 499937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能追踪者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能追踪者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499939;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔刃豹。' WHERE `ID` = 499940;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499941;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499942;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的魔能刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 499943;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瓦拉加尔风暴之翼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499945;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瓦拉加尔风暴之翼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499946;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只瓦拉加尔风暴之翼。' WHERE `ID` = 499947;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '骑乘或停放一辆昂贵的飞升兰博基尼。这是一种非常快速的载具。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499948;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战歌狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499982;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战歌狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499983;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战歌战狼。' WHERE `ID` = 499984;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只银翼夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499985;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只银翼夜刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499986;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只银翼夜刃豹。' WHERE `ID` = 499987;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狐崽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499988;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的狐族宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499989;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狐族伙伴。' WHERE `ID` = 499990;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的玛格汉恐狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499993;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的玛格汉恐狼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499994;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的玛格汉恐狼。' WHERE `ID` = 499995;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散天灾领主的死亡战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499996;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散天灾领主的死亡战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 499997;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散天灾领主死亡战马。' WHERE `ID` = 499998;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 500125;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '跃至敌人身后，造成${$804866m2+$804866ppl2+$AP*0.2}点物理伤害，使其眩晕$/1000;s3秒，并产生$/10;804864s1点怒气。', `ToolTipChs` = '眩晕。' WHERE `ID` = 500126;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '举起你的盾牌，使你的格挡几率提高$?s92105[ $s1%][]，格挡值提高$?s92105[$500613s1%][$s1%]，持续$d。

在激活状态下，格挡一次攻击将恢复$500493s1点能量。', `ToolTipChs` = '格挡几率和格挡值提高${$w1}%。' WHERE `ID` = 500168;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并在$d内不会因任何原因停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，则会在效果结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 500170;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '锁定一个目标并开始引导快速射击，造成 $500577s1% 远程武器伤害外加 ${$500577m2+$500577ppl2} 点伤害，每 $t1 秒生成 1 个|cffc7c7c7废料|r，持续 $d。

受|cffffffff废料射击|r的修正效果影响。

可在移动时使用。' WHERE `ID` = 500213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '目标感染枯萎，使附近敌人每秒受到${($d*1000/$t1)*($m1+0+$SP*0.169175)}点暗影伤害，持续$d秒。

$d秒后，枯萎从目标身上爆发，造成$500217s2点自然伤害。', `ToolTipChs` = '每$t1秒造成${$w1}点暗影伤害。' WHERE `ID` = 500217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '与虫群之心合而为一。' WHERE `ID` = 500221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '与集群意识融为一体。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 500222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '与集群意识融为一体。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 500223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '与集群意识融为一体。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 500224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '与集群意识融为一体。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 500225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '举起你的盾牌向目标发起挑战，嘲讽他们$d。', `ToolTipChs` = '被嘲讽。' WHERE `ID` = 500257;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '掷下一面|cffffffff恢复战旗|r，持续$d，每$500266t1秒为$500266a码内的盟友恢复${$500248m1+$500248ppl1+$STR*.25}点生命值，治疗量随你的力量提高，并使其受到的所有治疗效果提高$500266s2%。

@ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 500260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff集结战旗|r，持续$d，使$500265a1码范围内的所有盟友受到的伤害降低$500265s1%，并且受到的昏迷效果持续时间缩短$500265s3%。

@ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 500263;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会如何变形为黑曜石夜翼，使你能够背负一名盟友。这是一种飞行坐骑。' WHERE `ID` = 500315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会如何变身为黑曜石夜翼龙，允许你背负一名盟友飞行。这是一种飞行坐骑。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会如何变身为黑曜石夜翼龙，允许你背负一名盟友飞行。这是一种飞行坐骑。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会如何变身为黑曜石夜翼龙，允许你背负一名盟友飞行。这是一种飞行坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会如何变身为黑曜石夜翼龙，允许你背负一名盟友飞行。这是一种飞行坐骑。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰烬渡鸦。' WHERE `ID` = 500320;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤/解散你的灰烬乌鸦。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500321;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰烬乌鸦。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰烬乌鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500323;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰烬乌鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500324;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一个|cffffffff憎恶|r协助你战斗，占用3点|cffffffff生命之力|r。

它被疾病云雾环绕，当敌人造成伤害时，对其造成${$802353m1+$802353ppl1+$SP*0.25}点自然伤害，并使其攻击速度降低$578319s1%，持续$578319d。

|cff90ee90命令|r：立即在其周围释放强化疾病云雾。' WHERE `ID` = 500335;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一个|cffffffff憎恶|r协助你战斗，占用3点|cffffffff生命之力|r。

它周围环绕着疾病之云，当敌人造成伤害时，对其造成${$802353m1+$802353ppl1+$SP*0.25}点自然伤害，并使其攻击速度降低$578319s1%，持续$578319d。

|cff90ee90命令|r：立即在它周围释放一股强化疾病之云。' WHERE `ID` = 500365;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫红恐惧渡鸦。' WHERE `ID` = 500380;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫恐鸦。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500381;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫恐鸦。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500383;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绯红恐惧渡鸦。' WHERE `ID` = 500385;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的胭脂恐鸦。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500386;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的胭脂恐鸦。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的胭脂恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500388;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的胭脂恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500389;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红恐惧渡鸦。' WHERE `ID` = 500390;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红恐鸦。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500391;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红恐鸦。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500392;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500393;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500394;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的墨黑恐惧渡鸦。' WHERE `ID` = 500395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗黑恐鸦。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%。][提高地面移动速度${$w2}%。提高飞行移动速度280%。]' WHERE `ID` = 500396;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗黑恐鸦。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 500397;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗黑恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500398;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗黑恐鸦。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 500399;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘暮光潜猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 500406;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴剑齿虎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 500407;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴剑齿虎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 500408;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '目标感染枯萎病，使附近敌人每${($d*1000/$t1)*($m1+0+$SP*0.169175)}秒受到${($d*1000/$t1)*($m1+0+$SP*0.169175)}点暗影伤害，持续$d。

$d后，枯萎病从目标身上清除，造成$500217s2点自然伤害。', `ToolTipChs` = '每$t3秒造成${$w3}点暗影伤害。' WHERE `ID` = 500456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '目标感染枯萎病，使附近敌人每${($d*1000/$t1)*($m1+0+$SP*0.169175)}秒受到$d点暗影伤害。

$d后，枯萎病从目标身上清除，造成$500217s2点自然伤害。', `ToolTipChs` = '每$t3秒造成${$w3}点暗影伤害。' WHERE `ID` = 500457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '目标感染枯萎病，使附近敌人每${($d*1000/$t1)*($m1+0+$SP*0.169175)}秒受到$d点暗影伤害。

$d后，枯萎病从目标身上清除，造成$500217s2点自然伤害。', `ToolTipChs` = '每$t3秒造成${$w3}点暗影伤害。' WHERE `ID` = 500458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '目标感染枯萎病，使附近的敌人在$d内受到${($d*1000/$t1)*($m1+0+$SP*0.169175)}点暗影伤害。

$d后，枯萎病从目标身上消散，造成$500217s2点自然伤害。', `ToolTipChs` = '每$t3秒造成${$w3}点暗影伤害。' WHERE `ID` = 500459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人投掷一支巨型标枪，造成${$m1+0+$AP*0.665}点物理伤害，并使目标受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 500463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每有一个激活的|cff5ee2ff收割之魂|r，召唤1把|cffffffff幽灵镰刀|r，攻击附近的一名敌人，造成$d点伤害。$?s301986[在持续期间，|cffffffff灵魂打击|r造成的伤害提高$301986s1%。][]

用|cffffffff灵魂打击|r击中敌人时，会使|cFFFFFFFF幽灵镰刀|r攻击该敌人及其附近的5名敌人。

消耗|cff5ee2ff收割之魂|r和|cff5ee2ff灵魂灌注|r。

@ext:幽灵镰刀产生的威胁值会转移给死神。:ext@', `ToolTipChs` = '一把幽灵镰刀正在与你并肩作战。$?s301986[灵魂打击造成的伤害提高$301986s1%。][]' WHERE `ID` = 500484;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff法术防护战旗|r，持续$d，使$500548a1码范围内的敌人法术急速降低$500548s1%。

@ext:同时只能激活1面|cffffffff军旗|r。:ext@' WHERE `ID` = 500547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$d内造成${($d*1000/$T1)*($m1+0+$SP*.12+$AP*0.115)}点暗影伤害。', `ToolTipChs` = '缩短你下一次暗鸦之群的引导时间。' WHERE `ID` = 500566;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每激活一个|cffffffff收割之魂|r，召唤1把|cffffffff幽灵之镰|r，攻击附近一名敌人，造成$d点伤害。$?s301986[在持续期间，|cffffffff灵魂打击|r造成的伤害提高$301986s1%。][]
用|cffffffff灵魂打击|r攻击敌人时，会使|cFFFFFFFF幽灵之镰|r攻击该敌人及其附近5名敌人。以此方式造成的伤害会将仇恨转移至你身上。
消耗|cff5ee2ff收割之魂|r和|cff5ee2ff灵魂灌注|r。', `ToolTipChs` = '一把幽灵镰刀正在与你并肩作战。$?s301986[灵魂打击造成的伤害提高$301986s1%。][]' WHERE `ID` = 500576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道水之符文，使你在$d内的下一次直接魔法伤害，吸取目标相当于伤害值$s1%的法力值。

可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害会吸取目标相当于伤害量${$w1}%的法力值。' WHERE `ID` = 500639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以神圣能量爆发，对附近敌人造成 ${$803153m1+$803153ppl1+$AP*0.25+$sph*.25} 点神圣伤害，并每 $t3 秒触发一次|cffffffff狂热|r，持续 $d。@s:801450:0@

激活时，你的|cffffffff神殿守护者|r法术的能量消耗降低 $s1%。', `ToolTipChs` = '每 $t3 秒对附近敌人造成 ${$803153m1+$803153ppl1+$AP*.4+$SP*.25} 点物理伤害，持续 $d。

激活时，你的|cffffffff神殿守护者|r法术的能量消耗降低。' WHERE `ID` = 500694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向前旋风，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 500919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504669a1码内最多$i个敌人，使其流血，在$504669d内造成${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 500940;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一只|cffffffff食尸鬼|r协助你战斗，占用1点|cffffffff生命之力|r。

它的自动攻击为你恢复${$707000m1+$707000ppl1+(($INT*0.504)+($SP*0.504))*0.07}点生命值。

|cff90ee90命令|r：释放腐蚀瘟疫，击中最多$801514i个附近敌人，造成${(($INT*0.28+$SP*0.28)*0.2+($INT*0.504+$SP*0.504)*0.2)+$801514m1}点瘟疫伤害，并为每个|cffffffff食尸鬼|r为你恢复${$801514m3+$801514ppl3+$SP*0.22+$INT*.50}点生命值。' WHERE `ID` = 500971;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人冲锋，造成${$m2+0+$AP*0.09996}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 501546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人冲锋，造成${$m2+0+$AP*0.09996}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 501547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人冲锋，造成${$m2+0+$AP*0.09996}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 501548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害并产生怒气$?s500107[，并获得1层|cffffffff饥渴|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 501614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，治疗一个友方目标${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗效果递减。@s:706624:0@' WHERE `ID` = 501623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，为一个友方目标恢复${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗效果递减。@s:706624:0@' WHERE `ID` = 501624;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501662;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501663;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501664;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501665;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501666;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501667;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 501670;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502057;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502061;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502062;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 502063;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害使其受到周期性治疗效果降低$706913s1%，最多叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 502220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 502668;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 502669;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 502670;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 502671;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502672;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502673;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上汲取血液，造成 ${$m1+0+$AP*0.15} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 502678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504670a1码内最多$i个敌人，使其流血，在$504670d内造成${($504670d*1000/$504670t1)*($504670m1+$504670ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502725;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504671a1码内最多$i个敌人，使其流血，在$504671d内造成${($504671d*1000/$504671t1)*($504671m1+$504671ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502726;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504672a1码内最多$i个敌人，使其流血，在$504672d内造成${($504672d*1000/$504672t1)*($504672m1+$504672ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502727;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504673a1码内最多$i个敌人，使其流血，在$504673d内造成${($504673d*1000/$5046731)*($504673m1+$504673ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502728;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504674a1码内最多$i个敌人，使其流血，在$504674d内造成${($504674d*1000/$504674t1)*($504674m1+$504674ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502729;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504675a1码内最多$i个敌人，使其流血，在$504675d内造成${($504675d*1000/$504675t1)*($504675m1+$504675ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502730;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504676a1码内最多$i个敌人，使其流血，在$504676d内造成${($504676d*1000/$504676t1)*($504676m1+$504676ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504684a1码内最多$i个敌人，使其流血，在$504684d内造成${($504684d*1000/$504684t1)*($504684m1+$504684ppl1+$AP*0.05)}点物理伤害。' WHERE `ID` = 502732;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的宠物撕碎$504669a1码内的最多$i个敌人，使其流血，在$504669d内造成${($504669d*1000/$504669t1)*($504669m1+$504669ppl1+$AP*0.08)}点物理伤害。' WHERE `ID` = 502733;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励之赐|r
猛击地面，对附近敌人造成${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高）$?s572714[，并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff线列阵型|r影响的敌人造成$803131s2%额外伤害。' WHERE `ID` = 503127;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4} 点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低 $572714s1%，持续 $572714d][]。

对受到|cffffffff列队阵型|r影响的敌人造成 $803131s2% 的额外伤害。' WHERE `ID` = 503128;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff列队|r影响的敌人造成$803131s2%额外伤害。' WHERE `ID` = 503129;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4} 点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低 $572714s1%，持续 $572714d][]。

对受到 |cffffffff列阵|r 影响的敌人造成 $803131s2% 的额外伤害。' WHERE `ID` = 503130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff列队阵型|r影响的敌人造成$803131s2%额外伤害。' WHERE `ID` = 503131;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff列队阵型|r影响的敌人造成$803131s2%额外伤害。' WHERE `ID` = 503132;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低 $572714s1%，持续 $572714d][]。

对受到|cffffffff线列阵型|r影响的敌人造成的伤害提高 $803131s2%。' WHERE `ID` = 503133;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成 ${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff列队阵型|r影响的敌人造成$803131s2%的额外伤害。' WHERE `ID` = 503134;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，你将在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停止。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，你将在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，则会在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，则会在效果结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503347;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，你将在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503348;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内停止。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，则会在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内被停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，你将在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503350;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移动速度提高$s3%，免疫移动限制效果，并防止你在$d内停下。

短暂延迟后，你可以再次施放该技能猛踏地面，对附近敌人造成${$m1+0+$AP*0.1}点物理伤害。若未再次施放，你将在持续时间结束时自动猛踏。', `ToolTipChs` = '移动速度提高${$w3}%。免疫移动减速效果。无法停止移动。' WHERE `ID` = 503351;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF5ee2ff产生1个收割之魂|r
向$a1码锥形范围内的敌人释放灵魂之波，造成$s2%武器伤害外加$s1点冰霜伤害。' WHERE `ID` = 503531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的敏捷和智力提高$s1%。' WHERE `ID` = 503608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的敏捷和智力提高$s1%。' WHERE `ID` = 503609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，治疗一个友方目标${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗量递减。@s:706624:0@' WHERE `ID` = 503611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，治疗一个友方目标${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗效果递减。@s:706624:0@' WHERE `ID` = 503612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一个 |cFFFFFFFF神像|r 现在使你的精神提高 $503775s1%，持续 $503775d。' WHERE `ID` = 503774;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '精神提高${$w1}%。' WHERE `ID` = 503775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '粉碎附近敌人的灵魂，造成${$AP*0.342}点暗影冰霜伤害，并使其在$d内原地恐惧。

产生20点符文能量。', `ToolTipChs` = '恐惧。' WHERE `ID` = 504014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的|cffffffff食尸鬼|r驱散瘟疫，对$801514a1码内的敌人造成${$801514m1+$801514ppl1+$SP*0.375+$INT*.5}点瘟疫伤害，并为你每个|cffffffff食尸鬼|r恢复${$801514m3+$801514ppl3+$SP*0.22+$INT*.50}点生命值。

@ext:在|cFFFFFFFF亡灵：安抚|r状态下无法使用。:ext@' WHERE `ID` = 504021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '拥抱你的使命，在$d内每$t1秒恢复你最大生命值和能量的$s1%。', `ToolTipChs` = '每$t1秒恢复你最大生命值和能量的${$w1}%。' WHERE `ID` = 504151;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1+$SP*.32}点暗影伤害。

每次|cffffffff塔达拉姆的折磨|r对受|cffffffff吸血鬼之吻|r影响的敌人造成伤害时，该伤害会以100%的效果再次造成。' WHERE `ID` = 504275;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害。

每次|cffffffff塔达拉姆的折磨|r对受|cffffffff吸血鬼之吻|r影响的敌人造成伤害时，该伤害会以100%的效果再次造成。' WHERE `ID` = 504276;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害，并使其流血。

每当|cffffffff塔达拉姆的折磨|r对受|cffffffff吸血鬼之吻|r影响的敌人造成伤害时，该伤害会以100%的效果再次造成。' WHERE `ID` = 504277;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害，并使其流血。

每当 |cffffffff塔达拉姆的折磨|r 对受到 |cffffffff吸血鬼之吻|r 影响的敌人造成伤害时，该伤害会以 100% 的数值再次造成。' WHERE `ID` = 504278;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害，并使其流血。

每次 |cffffffff塔达拉姆的折磨|r 对受 |cffffffff吸血鬼之吻|r 影响的敌人造成伤害时，该伤害会以 100% 的数值再次造成。' WHERE `ID` = 504279;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害。

每次|cffffffff塔达拉姆的折磨|r对受|cffffffff吸血鬼之吻|r影响的敌人造成伤害时，该伤害会以100%的效果再次造成。' WHERE `ID` = 504280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '诅咒一个敌人，使其流血，在$d内受到$o1点暗影伤害$?s680731[并立即恢复你最大怒气的$805912s1%][]。

对受到|cffffffff吸血鬼之吻|r影响的敌人造成的所有周期性伤害，会以$681395s1%的数值复制到该敌人身上。', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1+$SP*.32} 点暗影伤害，并使其流血。

每当 |cffffffff塔达拉姆的折磨|r 对受到 |cffffffff吸血鬼之吻|r 影响的敌人造成伤害时，该伤害会以 100% 的数值再次造成。' WHERE `ID` = 504281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对附近所有敌人造成$s1%武器伤害外加${$m2+0}点伤害。

造成的伤害会收集一个|cffffffff灵魂碎片|r，最多可收集3个。' WHERE `ID` = 504537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '移除并免疫迷惑和瘫痪效果，持续$d，并恢复你最大生命值的$s2%。' WHERE `ID` = 504693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的暗影伤害现在有 $h% 的几率重置 |cffffffff暗鸦群|r 的冷却时间，并在 $500566d 内使你的下一次 |cffffffff暗鸦群|r 的引导时间缩短 $500566s1%。' WHERE `ID` = 504742;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋风前进，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 504912;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋风前进，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 504913;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋风前进，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 504914;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋风前进，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 504915;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋风前进，对路径上的敌人造成 ${$m1+0+$AP*.15} 点物理伤害。

定身时无法使用。' WHERE `ID` = 504916;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFFFFFFFF释放|r：造成${$520097m1*$<scalingbp>+$spfi*0.65}点火焰伤害，并在$520097d内额外造成${($520097d*1000/$520097T2)*($520097m1*$<scalingbp>+$SP*.1)}点火焰伤害。', `ToolTipChs` = '使用符文毁灭或奇术向敌人释放任意激活的符文。

释放：造成火焰伤害，并在$520097d内额外造成火焰伤害。' WHERE `ID` = 520091;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成$s1点火焰伤害，并在$d内额外造成$o2点火焰伤害。', `ToolTipChs` = '每$t2秒造成${$w2}点火焰伤害，持续$d' WHERE `ID` = 520097;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内，命令一群乌鸦每 $t1 秒对你面前的所有敌人造成 ${$m1+0+$AP*.25+$SP*1.0625} 点暗影伤害。', `ToolTipChs` = '每 $t1 秒在锥形范围内造成暗影伤害。' WHERE `ID` = 520270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内，命令一群乌鸦每 $t1 秒对你面前的所有敌人造成 ${$m1+0+$AP*.25+$SP*1.0625} 点暗影伤害。', `ToolTipChs` = '每 $t1 秒在锥形范围内造成暗影伤害。' WHERE `ID` = 520708;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内，命令一群乌鸦每 $t1 秒对你面前的所有敌人造成 ${$m1+0+$AP*.25+$SP*1.0625} 点暗影伤害。', `ToolTipChs` = '每 $t1 秒在锥形范围内造成暗影伤害。' WHERE `ID` = 520709;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF30级被动技能|r
使你的攻击强度提高，相当于智力值的$s1%。' WHERE `ID` = 520851;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你上方凝聚一颗强大的猩红宝珠，在$524906a1码范围内为最多$524906i个盟友恢复生命值，持续$524907d，恢复量为${($524907d*1000/$524907t1)*($524906m1+$524906ppl1+$bh*0.1125+$SPI*0.45+$STA*0.35)}。

每$t3秒生成2层|cFFE53935汇聚活力|r和$/10;t3点怒气。

@ext:治疗效果受耐力和精神加成:ext@', `ToolTipChs` = '治疗附近的盟友。每$t1秒产生2层|cFFE53935汇聚活力|r和$/10;s2点怒气。' WHERE `ID` = 524907;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '受到的魔法伤害提高${$w2}%。' WHERE `ID` = 525050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个扭曲的印记，将敌对力量从你身上偏转开，偏转所有法术和技能，持续$d，但在此期间你无法攻击或施法。

法术被偏转的施法者将沉默$525066d。', `ToolTipChs` = '偏转法术。被偏转的敌人还会被沉默，持续 $525066d。' WHERE `ID` = 525065;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '跃上神圣战马，使你的移动速度提高$527023s2%，并每$527270t3秒践踏附近敌人，造成${$527270m3+$527270ppl3+$AP*.2+$sph*.4}点神圣伤害，使其移动速度降低$527271s1%，持续$527271d，持续$d。

施放法术或技能将提前结束此效果。', `ToolTipChs` = '移动速度提高 ${$w2}%。对附近敌人造成神圣伤害。' WHERE `ID` = 527272;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高 ${$w2}%。飞行移动速度提高 310%。][地面移动速度提高 ${$w2}%。飞行移动速度提高 280%。]' WHERE `ID` = 530415;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高 ${$w2}%。飞行移动速度提高 ${$w3}%。' WHERE `ID` = 530416;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530417;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530418;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%。][地面移动速度提高${$w2}%。飞行速度提高280%。]' WHERE `ID` = 530419;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 530420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 530421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 530422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高 ${$w2}%。飞行移动速度提高 310%。][地面移动速度提高 ${$w2}%。飞行移动速度提高 280%。]' WHERE `ID` = 530423;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '地面移动速度提高 ${$w2}%。飞行移动速度提高 ${$w3}%。' WHERE `ID` = 530424;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530425;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散该坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530426;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高 ${$w2}%。飞行移动速度提高 310%。][地面移动速度提高 ${$w2}%。飞行移动速度提高 280%。]' WHERE `ID` = 530427;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高 ${$w2}%。飞行移动速度提高 ${$w3}%。' WHERE `ID` = 530428;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530429;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530430;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高 ${$w2}%。飞行移动速度提高 310%。][地面移动速度提高 ${$w2}%。飞行移动速度提高 280%。]' WHERE `ID` = 530431;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高 ${$w2}%。飞行移动速度提高 ${$w3}%。' WHERE `ID` = 530432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '$?s91774[地面移动速度提高 ${$w2}%。飞行移动速度提高 310%。][地面移动速度提高 ${$w2}%。飞行移动速度提高 280%。]' WHERE `ID` = 530435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '地面移动速度提高 ${$w2}%。飞行移动速度提高 ${$w3}%。' WHERE `ID` = 530436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '速度提高 ${$w2}%。' WHERE `ID` = 530438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海象人滩涂滑行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海象人滩涂滑行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530440;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海象人滩涂滑行者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530441;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海象人滩涂滑行者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530442;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海象人岸行者滑翔机。' WHERE `ID` = 530443;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（水）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（水）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530445;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（水）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（水）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530447;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒 - 狂怒风暴（水）。' WHERE `ID` = 530448;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（火）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（火）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（火）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（火）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530452;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒 - 狂怒风暴（火）。' WHERE `ID` = 530453;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（风）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530454;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（风）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530455;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（风）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——狂怒风暴（风）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒 - 狂怒风暴（风）。' WHERE `ID` = 530458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰战马。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰战马。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530461;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530462;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能烬龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能烬龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530464;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能烬龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530465;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能烬龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530466;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（邪能）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530467;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（邪能）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530468;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（邪能）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530469;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（邪能）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530470;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（奥术）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530471;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（奥术）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530472;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（奥术）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530473;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（奥术）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530474;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（冰霜）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530475;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（冰霜）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530476;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（冰霜）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（冰霜）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530478;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（大地）。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（大地）。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530480;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（大地）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530481;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒风（大地）。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530482;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的禄乌，福运之虎。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530483;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的禄乌，福运之虎。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530484;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的禄乌，福运之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530485;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的禄乌，福运之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530486;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狴犴，律法之虎。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530487;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狴犴，律法之虎。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530488;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狴犴，律法之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530489;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狴犴，律法之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530490;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色狐崽宠物。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530491;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色狐崽宠物。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530492;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530493;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530494;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色狐崽宠物。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530495;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色狐崽宠物。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530496;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530497;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530498;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰色狐崽宠物。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530499;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰色狐崽宠物。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530500;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530501;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530502;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽灵狐狼魔宠。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 530503;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽灵狐狼魔宠。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 530504;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽灵狐狼魔宠。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 530505;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽灵狐狼魔宠。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 530506;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫色狐崽宠物。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530507;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫色狐崽宠物。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530508;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530509;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530510;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗红色狐崽宠物。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530511;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗红色狐崽宠物。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530512;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗红色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530513;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗红色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530514;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的亮红色狐崽宠物。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530515;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的亮红色狐崽宠物。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530516;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的亮红色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530517;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的亮红色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530518;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色狐崽宠物。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530519;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色狐崽宠物。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530520;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530521;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色狐崽宠物。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530522;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的嗜血装甲恐蝠。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530523;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的嗜血装甲恐蝠。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530524;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的嗜血装甲蝙蝠。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530525;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的嗜血装甲蝙蝠。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的沐月猫科。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530527;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的沐月猫科。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的沐月猫科。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的沐月猫科。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缠梦织梦者。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缠梦织梦者。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缠梦织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530533;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缠梦织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530534;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬幕织梦者。', `ToolTipChs` = '$?s91774[陆地移动速度提高${$w2}%。飞行移动速度提高310%。][陆地移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530535;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬幕织梦者。', `ToolTipChs` = '陆地移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530536;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬幕织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬幕织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530538;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋日织梦者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 530539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋日织梦者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 530540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋日织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋日织梦者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 530542;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '来自血法师的静脉爆裂和生命撕裂的伤害提高${$w1}%。' WHERE `ID` = 532623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。
可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害额外造成相当于该伤害${$w1}%的火焰伤害。' WHERE `ID` = 534803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。
移动中可使用。', `ToolTipChs` = '你的下一次直接魔法伤害额外造成相当于该伤害${$w1}%的火焰伤害。' WHERE `ID` = 534804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。
可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害额外造成相当于该伤害${$w1}%的火焰伤害。' WHERE `ID` = 534805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。
可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害额外造成相当于该伤害${$w1}%的火焰伤害。' WHERE `ID` = 534806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道火焰符文，你的下一个直接伤害法术会额外造成$s1%的火焰伤害。持续$d。

可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害额外造成相当于该伤害${$w1}%的火焰伤害。' WHERE `ID` = 534807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙焰，对一名敌人造成${$m1+0+$spfi*0.48}点火焰伤害，并对最多${$x1-1}名附近额外敌人造成伤害。' WHERE `ID` = 535509;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙焰，对一名敌人造成${$m1+0+$spfi*0.48}点火焰伤害，并对最多${$x1-1}名附近额外敌人造成伤害。' WHERE `ID` = 535510;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙焰，对一名敌人造成${$m1+0+$spfi*0.48}点火焰伤害，并对最多${$x1-1}名附近额外敌人造成伤害。' WHERE `ID` = 535511;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙焰，对一名敌人造成${$m1+0+$spfi*0.48}点火焰伤害，并对最多${$x1-1}名附近额外敌人造成伤害。' WHERE `ID` = 535512;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF等级20 被动|r
教你|cffffffff原始武器|r，使用后将根据你使用单手武器还是双手武器提供不同的增益效果。@s:801242:0@@s:704098:0@' WHERE `ID` = 537218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 543688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$556233d内受到的第一次近战攻击的物理伤害降低${(-$556233m1)+$556233ppl1+$AP*0.25}。', `ToolTipChs` = '使下一次攻击造成的物理伤害降低${$w1}点。' WHERE `ID` = 556233;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '传送至一名敌人，在其脚下召唤一个诱饵，并将其标记，持续 $d。对其造成近战伤害会为此效果叠加一层，最多 $u 层。

在 $557326d 内再次激活此技能将对目标造成 ${$557328m1+$AP*.55} 点物理伤害，每层效果使伤害提高 $s3%，然后传送回你的诱饵处。

可在 |cffffffffElude|r 状态下使用。', `ToolTipChs` = '被强盗标记。叠加层数会提高重新激活此技能所受到的伤害。' WHERE `ID` = 557325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$557326d内重新激活此技能会对你的目标造成${$557328m1+$557328ppl1+$AP*0.55}点物理伤害，每层|cFFFFFFFF迂回战术|r使伤害提高$557325s3%，然后将你传送回诱饵处。' WHERE `ID` = 557328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及附近最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 560171;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及附近最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 560172;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及附近最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 560173;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及附近最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 560174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及附近最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 560175;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '移动急速提高${$w2}%。' WHERE `ID` = 560420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 560428;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 560429;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff收割|r、|cffffffff追魂者|r和|cFFFFFFFF幽魂之刃|r的暴击几率和暴击伤害提高$s1%。' WHERE `ID` = 560434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使小队和团队成员造成的所有伤害提高$s1%。不与类似效果叠加。

此外，你的|cFFFFFFFF毁灭|r和|cFFFFFFFF时间撕裂|r获得额外$s2%的法术强度加成。', `ToolTipChs` = '造成的伤害提高${$w1}%。' WHERE `ID` = 560528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '完全引导|cFFFFFFFF地穴虫群|r后，你召唤一个|cffffffff腐烂怪|r，它会跑向敌人并在$807640t2秒后爆炸，造成${$500585m1+$500585ppl1+$SP*0.335}点瘟疫伤害。' WHERE `ID` = 560800;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff灵魂打击|r 现在窃取目标的部分生命值和力量，持续 $800436d，并以更高的数值赋予你。' WHERE `ID` = 560919;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '开始挥舞武器，对最多$560932i名附近敌人造成${$560932m1+$560932ppl1+$AP*.25}点物理伤害。', `ToolTipChs` = '每$560933t秒造成$560932s1%武器伤害外加$560931s1点物理伤害。' WHERE `ID` = 560933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '灌注你以雷欧克之灵，使近战攻击速度提高$s1%，最多叠加$u层。', `ToolTipChs` = '攻击速度提高${$w1}%。

纪念雷奥克。' WHERE `ID` = 560974;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 561032;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 561033;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 561034;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '吟唱一个强大的仪式，在你附近召唤$561316s1 |cffffffff腐烂冰霜巨人|r协助你战斗，持续$561316d，并产生$/10;561317s1符文能量，每$t1秒重复一次，持续$d。

在此期间，你的亡灵仆从必定造成爆击。', `ToolTipChs` = '必定造成爆击。' WHERE `ID` = 561138;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '施放|cffffffff无羁狂怒|r现在会使你开始挥舞武器，在$560933d内对最多$560932i个附近敌人造成${$560932m1+$560932ppl1+$AP*.3}点物理伤害。' WHERE `ID` = 561359;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内，命令一群乌鸦每 $t1 秒对你面前的敌人造成 ${$m1+0+$AP*.25+$SP*1.0625} 点暗影伤害。', `ToolTipChs` = '每 $t1 秒在锥形范围内造成暗影伤害。' WHERE `ID` = 562024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内，命令一群乌鸦每 $t1 秒对你面前的敌人造成 ${$m1+0+$AP*.25+$SP*1.0625} 点暗影伤害。', `ToolTipChs` = '每 $t1 秒在锥形范围内造成暗影伤害。' WHERE `ID` = 562025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 567531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 567532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提升。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并造成$567557s3%的额外伤害][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 567555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成 ${$m1+0+$SP*1.05} 点多彩伤害，并使所有法术和技能的冷却时间缩短 $802804s1%。' WHERE `ID` = 567589;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成 ${$m1+0+$SP*1.05} 点多彩伤害，并使所有法术和技能的冷却时间缩短 $802804s1%。' WHERE `ID` = 567590;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '力量提高$s1%。' WHERE `ID` = 570100;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '攻击者对此目标的攻击强度提高${$m1+$ppl1+$AGI*0.15}。' WHERE `ID` = 570159;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 570205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF20级被动技能|r
使你的法术穿透提高${-($m1+0)}点，数值随等级提升。' WHERE `ID` = 570338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上的每个你的火焰法师周期性效果使其伤害提高15%][]。' WHERE `ID` = 570750;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从所有小队和团队成员身上长出，持续$d，击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 572116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，并使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572142;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，并使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572143;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，并使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572144;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，并使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572145;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，并使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向敌人投掷一柄巨型长矛，造成${$m1+0+$AP*0.665}点物理伤害，使其受到的所有治疗效果降低$804572s1%，持续$804572d。' WHERE `ID` = 572147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯形态|r
对一名敌人造成${$m1+$sps*0.466229}点暗影伤害，并产生怒气$?s500107[，同时获得1层|cffffffff渴血|r.@s:706613:0@][。]$?s807489[

可在移动时使用。][]' WHERE `ID` = 572332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲值。' WHERE `ID` = 572341;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲值。' WHERE `ID` = 572342;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，治疗一个友方目标${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗效果递减。@s:706624:0@' WHERE `ID` = 572575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙息烈焰，对一名敌人及最多${$x1-1}个附近敌人造成${$m1+0+$spfi*0.48}点火焰伤害。' WHERE `ID` = 572623;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '使爆炸和内萨里奥之焰的伤害提高${$w1}%，可叠加$u层。

额外施加不会刷新持续时间。' WHERE `ID` = 572625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对$a1码内所有队伍和团队成员施加|cFFFFFFFF蚀影箭矢|r。' WHERE `ID` = 572784;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '演奏一段令人心碎的旋律，造成${$m2+0+$AP*.42}点魔法伤害，并使$a1码内所有敌人受到的治疗效果降低$s1%，持续$d。

此外，你在$572820d内的下一次|cffffffff叙事曲|r将免费施放，且伤害提高$572820s2%。', `ToolTipChs` = '受到的治疗效果降低${$w1}%。' WHERE `ID` = 572821;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '旋转并用两把武器攻击，对$a1码内最多$i个敌人造成$524857s1%武器伤害，再加上${$524857m2+$spfi*0.2}点伤害。

你的主手攻击造成物理伤害，副手攻击造成火焰伤害。' WHERE `ID` = 572848;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并且造成的伤害提高$567557s3%][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并造成$567557s3%的额外伤害][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
对一名敌人引导风暴光束，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并造成$567557s3%的额外伤害][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并造成$567557s3%的额外伤害][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572864;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2}}点冰霜伤害，伤害随你的法术急速提升。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，且造成的伤害提高$567557s3%][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572865;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff电击|r]可在引导时立即施放$?s578299[，并且造成的伤害提高$567557s3%][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572866;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcc99ff消耗20点静电|r
引导一道风暴光束射向敌人，在$d内造成${($d*1000/$T1)*($m1+0+$SP*.2)}点冰霜伤害，伤害随你的法术急速提高。

$?s560020[|cFFFFFFFF盐水|r][|cffffffff震击|r]可在引导时立即施放$?s578299[，并造成$567557s3%的额外伤害][]。', `ToolTipChs` = '在$d内造成$o1点冰霜伤害。' WHERE `ID` = 572867;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯形态|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[
产生1层|cffffffff渴血|r。][]' WHERE `ID` = 572907;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击你的目标，造成${$m1+0+$AP*0.05+$sps*0.1}点暗影伤害，并恢复相当于伤害量100%的生命值。' WHERE `ID` = 573050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一个敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至目标死亡或经过$807418d。][]', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1} 点暗影伤害。' WHERE `ID` = 573052;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一个敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续直到其死亡或经过$807418d。][]', `ToolTipChs` = '每 $t1 秒造成 ${$m1+$ppl1} 点暗影伤害。' WHERE `ID` = 573053;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的触摸腐蚀目标的护甲与意志，使目标的护甲降低$s1%，受到魔法伤害提高$573076s1%，持续$d，并产生符文能量。', `ToolTipChs` = '护甲降低${$w1}%，受到的法术伤害提高$573076s1%。' WHERE `ID` = 573071;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤2只血虫协助你战斗。血虫会随时间持续流血，存活越久受到的伤害越高。$?s681078[

|cFFE53935强化|r：持续时间延长$/1000;681398s2秒，并额外召唤1个融合体。][]$?s560259[

每层|cFFFFFFFF饥渴|r使持续时间延长$/1000;570744s1秒。][]' WHERE `ID` = 573299;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，并产生符文能量。' WHERE `ID` = 573316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲。' WHERE `ID` = 573317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲。' WHERE `ID` = 573318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲。' WHERE `ID` = 573319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲。' WHERE `ID` = 573321;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一名敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，产生符文能量，并使你的攻击在$573320d内无视其$573320s1%的护甲。' WHERE `ID` = 573322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤$s1个血寄生虫协助你战斗，持续$d。$?s681078[
|cFFE53935强化|r：持续时间延长$/1000;681398s2秒，并额外召唤1个融合体。][]$?s560259[
每层|cFFFFFFFF饥渴|r使持续时间延长$/1000;570744s1秒。][]' WHERE `ID` = 573356;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一个血肉聚合体协助你战斗，持续$d。

该聚合体会定期对目标发动|cffffffff血之打击|r，造成${$589023m1*$<scalingbp>+$sps*.4+$AP*.15}点暗影伤害，并为你恢复相当于伤害值$504711s1%的生命值。$?s681078[

|cFFE53935强化|r：持续时间延长$/1000;681398s2秒，并额外召唤1个聚合体。][]$?s560259[

每层|cFFFFFFFF饥渴|r效果使持续时间延长$/1000;570744s1秒。][]' WHERE `ID` = 573357;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff消耗$704518s1%的最大法力值|r
治疗盟友$?s704518[ ${$m1+$C*0.1*4+$SP*0.5}][]点生命值，数值受最大法力值影响。', `ToolTipChs` = '唤星者的猎人射击技能为你恢复少量生命值。' WHERE `ID` = 574154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff消耗$574329s1%最大法力值|r
用艾露恩的触碰快速治疗一名盟友$?s574329[，恢复${($m1+$POWER1*0.08+$SP*0.2+$RAP*.1)*((100+$887014ppl3)/100)}点生命值][]，治疗量随最大法力值提高。$?s524781[

|cffffffff月蚀|r：此法术变为瞬发，并返还其法力值消耗和1层|cffffffff月相|r。][]', `ToolTipChs` = '唤星者的女猎手射击技能会为你恢复少量生命值。' WHERE `ID` = 574328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '激活时，消耗|cff66ccff散落星辰|r造成的伤害和获得的法力值翻倍。@s:804716:0@
@ext:与其他|cffffffff架势|r共享冷却时间。:ext@', `ToolTipChs` = '消耗|cff66ccff散落星辰|r造成的伤害和获得的法力值翻倍。@s:572315:0@' WHERE `ID` = 574360;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成 ${$m1+0+$SP*1.05} 点多彩伤害，并使所有法术和技能的冷却时间缩短 $802804s1%。' WHERE `ID` = 578307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成 ${$m1+0+$SP*1.05} 点多彩伤害，并使所有法术和技能的冷却时间缩短 $802804s1%。' WHERE `ID` = 578308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成 ${$m1+0+$SP*1.05} 点多彩伤害，并使所有法术和技能的冷却时间缩短 $802804s1%。' WHERE `ID` = 578309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下的地面召唤出一根巨大的石笋，攻击该敌人及周围最多$?s706173[6][4]个敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每击中一个目标，产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。]

@ext:与其它|Cffffffff地震|r法术共用冷却时间。:ext@' WHERE `ID` = 582532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '移动速度提高$?s33388[60%][40%]。' WHERE `ID` = 619435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '移动速度提高$?s33388[60%][40%]。' WHERE `ID` = 619440;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619441;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619442;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619443;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '移动速度提高$?s33388[60%][40%]。' WHERE `ID` = 619445;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619447;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619448;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 619449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的伤害性法术有一定几率使你的法术伤害提高$24025s1点，持续$24025d。每2分钟只能触发一次。' WHERE `ID` = 637263;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的伤害性法术有一定几率使你的法术伤害提高$24025s1点，持续$24025d。每2分钟只能触发一次。' WHERE `ID` = 637280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的亡灵仆从的近战急速提高$s1%，并且它们的近战自动攻击暴击时有$h%几率触发|cFFFFFFFF骨棒|r，造成相当于伤害$s2%的暗影伤害。' WHERE `ID` = 638403;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 643688;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '你的下一个地狱火冲击不消耗资源，且伤害提高${$w2}%。' WHERE `ID` = 680197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff吸取 $805553s1% 最大法力值|r
|cff66ccff施加1层散落星辰|r
发射一支附魔箭矢，造成 $s3% 远程武器伤害外加 ${$m2+$POWER1*0.0385+$spa*0.25} 点奥术伤害，伤害额外基于你的最大法力值提高。$?s92134[

|cffffffff月蚀|r：额外施加一层 |cFFFFFFFF散落星辰|r。][]
@s:804378:0@' WHERE `ID` = 680220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '远程自动攻击额外造成${$m3+$AP*0.15)}点暗影伤害。', `ToolTipChs` = '攻击造成 ${$w3} 点暗影伤害。' WHERE `ID` = 680275;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '显示你激活了多少只战争猎鹰。', `ToolTipChs` = '你有一只战鹰激活！每秒产生1点集中值。$?s705098[受到的伤害降低${$w3}%。][]' WHERE `ID` = 680278;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$d的通道，聚集一股烈焰之力，然后沿$680370a1码直线释放，对敌人造成${$680371m1+$680371ppl1+$spfi*1.0}点火焰伤害，同时为盟友恢复${$680370m1+$680370ppl1+$bh*2.0}点生命值。

无视无敌、免疫和抗性效果。

消耗|cffffffff烈焰施法|r层数，每层使该法术的伤害和治疗效果提高$680382s1%。' WHERE `ID` = 680369;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的治疗会触发被治疗目标周围的圣光脉冲，对附近敌人造成 ${$680398m1*$<scalingbp>+$AP*0.05+$AGI*0.2} 点神圣伤害。

每0.5秒只能触发一次。' WHERE `ID` = 680397;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每拥有 ${($m1*$m2)*2} 点护甲值，你的攻击强度提高 2 点。' WHERE `ID` = 680569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '当|cFFFFFFFF无畏|r激活时，你的|cFFFFFFFF暮光盾掷|r的冷却时间缩短$/1000;s1秒。

此外，你的|cffffffff暮光震击|r现在会额外攻击主目标附近的2名敌人。' WHERE `ID` = 680575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff吸取 $805553s1% 最大法力值|r
|cff66ccff施加1层散落星辰|r
发射一枚附魔箭矢，造成 $s3% 远程武器伤害外加 ${$m2+$POWER1*0.0385+$spa*0.25} 点奥术伤害，伤害额外基于你的最大法力值提高。$?s92134[

|cffffffff月蚀|r：额外施加一层|cFFFFFFFF散落星辰|r。][]
@s:804378:0@' WHERE `ID` = 680586;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff吸取 $805553s1% 最大法力值|r
|cff66ccff施加1层散落星辰|r
发射一枚附魔箭矢，造成 $s3% 远程武器伤害外加 ${$m2+$POWER1*0.0385+$spa*0.25} 点奥术伤害，伤害额外基于你的最大法力值提高。$?s92134[

|cffffffff月蚀|r：额外施加一层|cFFFFFFFF散落星辰|r。][]
@s:804378:0@' WHERE `ID` = 680587;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff吸取 $805553s1% 最大法力值|r
|cff66ccff施加1层散落星辰|r
发射一枚附魔箭矢，造成 $s3% 远程武器伤害外加 ${$m2+$POWER1*0.0385+$spa*0.25} 点奥术伤害，伤害额外基于你的最大法力值提高。$?s92134[

|cffffffff月蚀|r：额外施加一层 |cFFFFFFFF散落星辰|r。][]
@s:804378:0@' WHERE `ID` = 680588;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff吸取$805553s1%最大法力值|r
|cff66ccff施加1层散落星辰|r
发射一支附魔箭矢，造成$s3%远程武器伤害外加${$m2+$POWER1*0.0385+$spa*0.25}点奥术伤害，伤害额外基于你的最大法力值提高。$?s92134[

|cffffffff月蚀|r：额外施加一层|cFFFFFFFF散落星辰|r。][]
@s:804378:0@' WHERE `ID` = 680589;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '成为$d的光辉典范，所有主要属性提高$s1%，并使你的护甲值提高相当于智力值5倍的数值。

在持续时间内，|Cffffffff太阳之跃|r的冷却时间缩短$s3%。', `ToolTipChs` = '光明典范。所有主属性提高${$w1}%，护甲值提高相当于智力5倍的数值。

|Cffffffff炽天使之步|r冷却时间缩短${$w3}%。' WHERE `ID` = 680639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的智力和耐力提高$s1%。' WHERE `ID` = 680936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷一把锤子$?s680405[和最多$x个附近的敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s680405[，并波及最多$x名附近敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s680405[，并波及最多$x名附近敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s680405[，并波及最多$x名附近敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s680405[，并波及最多$x名附近敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681423;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷战锤$?s680405[，并波及最多$x名附近敌人，][]造成${$m1+0+$spn*0.355+$AP*0.155}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 681424;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的智力和耐力提高$s1%。' WHERE `ID` = 681477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的耐力提高$s1%，并让|cffffffff大地之怒|r额外叠加1层。' WHERE `ID` = 681479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使|cffffffff血箭|r、|cffffffff血月冲击|r和|cffffffff猩红浪潮|r造成的伤害和法术强度加成提高$s2%。

此外，|cffffffff血箭|r造成的伤害现在会降低所有抗性${-($803722m1+$803722ppl1)}点，并使目标受到的魔法伤害提高$803722s2%，持续$803722d。', `ToolTipChs` = '使|cFFFFFFFF鲜血仪式|r的治疗效果提高${$w1}%，并缩短|cFFFFFFFF血月冲击|r的施法时间${$w2}%。' WHERE `ID` = 681792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699760;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '此坐骑通过在PvP赛季（经典）结束时，位列1v1或2v2排行榜前十名获得。' WHERE `ID` = 699762;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699763;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699764;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '此坐骑通过在PvP赛季（经典）结束时，位列1v1或2v2排行榜前十名获得。' WHERE `ID` = 699765;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699766;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散此坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。

当PvP进度（经典旧世）结束时，在1v1排行榜前十名或2v2排行榜前十名中获得此坐骑。' WHERE `ID` = 699767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '此坐骑通过在PvP赛季（经典）结束时，位列1v1或2v2排行榜前十名获得。' WHERE `ID` = 699768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在|Cffffffff主动脉猛攻|r效果结束时，前方$806214a1码锥形区域内的所有敌人受到${$806214m1*$<scalingbp>+$AP*0.5}点物理伤害。

此效果对流血目标造成的伤害提高$s2%。' WHERE `ID` = 704115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在目标位置召唤一个|cffffffff咆哮篝火|r，持续$d。

篝火$704279a1码范围内的友方每$704279t1秒恢复${$704279m1+$704279ppl1+$bh*0.1+$SPI*.3}点生命值，效果受你的精神和治疗法术强度加成，并且其精神力提高$704279s3%。' WHERE `ID` = 704278;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
向一个|cff3399ff冻结|r的敌人召唤冰霜巨石，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

此法术必定造成爆击。][]

@ext:伤害随你的爆击等级提高。:ext@' WHERE `ID` = 704355;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '治疗一名友方目标${$m1+0+$SP*0.678496}点生命值，数值随|cffcfa6ff狂乱|r提高，并使其爆击几率提高$s2%，可叠加$u次，持续$d。', `ToolTipChs` = '爆击几率提高$S2%。' WHERE `ID` = 704473;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '承受的物理伤害现在使下一次攻击在$556233d内受到的物理伤害降低${($556233m1+$AP*0.2)}点。' WHERE `ID` = 704626;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在接下来的$704772d内，你骑乘一头|cFFFFFFFF战刃豹|r，移动速度提高$704772s2%。

骑乘战刃豹时，施法不会使你下坐骑，且你无法被减速。', `ToolTipChs` = '移动速度提高${$704772w2}%，可在骑乘时施法。' WHERE `ID` = 704772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的|cffff7f7f余烬|r消耗技能现在变为瞬发，并有$h%的几率返还消耗，同时使你的爆击几率提高$s3%，持续$d。', `ToolTipChs` = '烬火消耗技能变为瞬发，并有几率返还其消耗。' WHERE `ID` = 704823;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '由|cFFFFFFFF暮光盾掷|r造成的伤害会为你提供伤害量$s1%的护盾，持续$850002d。额外的护盾会叠加到剩余的吸收量上，并刷新其持续时间。', `ToolTipChs` = '|cFFFFFFFF暮光盾掷|r造成的伤害会使你获得相当于伤害量${$w1}%的护盾，持续$850002d。额外的护盾会叠加。' WHERE `ID` = 704889;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '有效治疗自己现在使你受到的物理伤害降低${$705299m1+$STA*0.1}，持续$705299d。

每15秒只能触发一次。' WHERE `ID` = 705298;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '受到的物理伤害降低${$w1}。' WHERE `ID` = 705299;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使用|cffffffff猎犬主人之唤|r会召唤$800768s1只|cffffffff次级暗影猎犬|r，持续$803886d，它们会扑向目标并造成${$706332m2+($pl*2)}点暗影伤害。', `ToolTipChs` = '使用|cffffffff猎犬主人之唤|r会召唤$800768s1只次级|cffffffff暗影猎犬|r，它会扑向目标并造成${$706332m2+($pl*2)}点暗影伤害。

次级|cffffffff暗影猎犬|r将持续$800768d。' WHERE `ID` = 705450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成魔法伤害现在有$706473h%的几率使你的急速提高$705751s1%，持续$705751d。' WHERE `ID` = 705750;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '用自动攻击对该目标造成伤害时，会为你恢复相当于伤害值 $532612s1% 的生命值。', `ToolTipChs` = '用自动攻击对该目标造成伤害时，现在会为你恢复相当于伤害值${$532612w1}%的生命值。' WHERE `ID` = 706654;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '当你获得|cff5ee2ff灵魂灌注|r时，你的移动速度提高$560420s2%，持续$560420d。' WHERE `ID` = 706786;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff力量战旗|r，持续$d，使$500602a1码范围内的盟友基础生命值提高$500602s1%，并使其受到的缴械效果持续时间缩短$500602s2%。

@ext:同时只能激活1面|cffffffff战旗|r。:ext@' WHERE `ID` = 706805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的|cffffffff凤凰|r俯冲向目标友方，对路径上最多$706855x1名友方施以火焰庇护，吸收${$706855m1*$<scalingbp>+$BH*0.3+$SPI*0.5}点伤害，持续$706855d，数值受你的治疗法术强度和精神加成。', `ToolTipChs` = '一只凤凰正在俯冲前来援助你！' WHERE `ID` = 706854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤不安的亡者起身并向前行进。

当它们抵达敌人时会发生爆炸，对附近敌人造成 ${$707010m1*$<scalingbp>+$SP*.75} 点瘟疫伤害，并使其移动速度降低 $707010s2%，持续 $707010d。' WHERE `ID` = 707007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内招架下一次对你的攻击。成功以此方式招架攻击将使敌人的近战武器缴械，持续 $707722d。', `ToolTipChs` = '下一次招架将缴械攻击者。' WHERE `ID` = 707170;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的 |cffffffff憎恶|r 和 |cffffffff腐朽巨像|r 造成的爆击现在会 |cFFFFFFFF啃咬|r 你的目标，对其造成 ${$707284m1+($SP*2.25)*0.5} 点伤害。' WHERE `ID` = 707283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
向一个|cff3399ff冻结|r的敌人召唤冰砾，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

该法术必定造成暴击。][]

@ext:伤害随你的暴击等级提高。:ext@' WHERE `ID` = 707399;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
向一个|cff3399ff冻结|r的敌人召唤冰砾，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

该法术必定造成暴击。][]

@ext:伤害随你的暴击等级提高。:ext@' WHERE `ID` = 707400;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
召唤冰霜巨石砸向一个|cff3399ff冻结|r的敌人，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

此法术必定造成爆击。][]

@ext:伤害随你的爆击等级提高。:ext@' WHERE `ID` = 707401;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
召唤冰霜巨石砸向一个|cff3399ff冻结|r的敌人，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

此法术必定造成爆击。][]

@ext:伤害随你的爆击等级提高。:ext@' WHERE `ID` = 707402;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '达到$u层时，在$712427d内，你的下一次|cffffffff猎鹰打击|r消耗降低$712427s2%，并使敌人受到的治疗效果降低$712428s1%，持续$712428d。', `ToolTipChs` = '叠加至$u层时，你的下一次|cffffffff猎鹰打击|r在$712427d内消耗降低$712427s2%，并使敌人受到的治疗效果降低$712428s1%，持续$712428d。' WHERE `ID` = 707539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在接下来的$704772d内，你骑乘一匹|cFFFFFFFF战刃豹|r，移动速度提高$704772s2%。
骑乘战刃豹时，施法不会使你下坐骑，且你无法被减速。', `ToolTipChs` = '移动速度提高$?s300256[60][40]%，可在骑乘时施法。' WHERE `ID` = 707752;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '提高|cFFFFFFFF幽灵武器|r造成的额外冰霜伤害$s1%。' WHERE `ID` = 707908;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff3399ff需要冻结目标|r
召唤冰霜巨石砸向一个|cff3399ff冻结|r的敌人，造成${$m1+0+$spfr*1.405}点冰霜伤害。$?s560852[

此法术必定造成爆击。][]

@ext:伤害随你的爆击等级提高。:ext@' WHERE `ID` = 707911;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你下一次|cFFFFFFFF冰川冲击|r的伤害提高$s1%，持续$d，可叠加$u层。
达到10层时，你的下一次|cFFFFFFFF冰川冲击|r将造成爆击，伤害提高50%。', `ToolTipChs` = '使你的下一次|cFFFFFFFF冰川冲击|r造成的伤害提高${$w1}%，持续$d，最多可叠加$u层。

达到10层时，你的下一次|cFFFFFFFF冰川冲击|r将造成爆击，伤害提高50%。' WHERE `ID` = 712434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的阿曼尼战熊。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 743688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff野性打击|r和|cffffffff毒刺|r造成的伤害现在会撕裂敌人，使其在$801472d内流血，造成$801472o1点物理伤害，可叠加$801472u层。

|cffffffff毒刺|r造成的伤害现在会将你的周期性效果扩散至$560965a码内的$560965i个敌人，并使其持续时间延长$/1000;561161s1秒。' WHERE `ID` = 800077;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你召唤一朵飞云并骑乘上去。这是一种非常快速的坐骑。此坐骑仅可在外域或诺森德召唤。', `ToolTipChs` = '飞行速度提高${$w2}%。' WHERE `ID` = 800119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂一个敌人，造成$s2%武器伤害加成${$m1+0+$AP*.35}，并对其施加一个暗盾，吸收接下来${$m3}点治疗量，持续$560361d，同时产生符文能量。' WHERE `ID` = 800172;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人造成$s1%武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 800178;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '远程技能发射一支淬毒箭矢，在$500104d内造成$500104o1点自然伤害，可叠加$500104u层。

同一时间只能激活1个|cffffffff箭袋|r。

@ext:与其他|cffffffff箭袋|r共享冷却时间。:ext@', `ToolTipChs` = '你的远程技能射出淬毒箭矢，造成额外自然伤害。' WHERE `ID` = 800260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '强化你的防御，使受到的所有伤害降低$s1%，并免疫昏迷效果，持续$d。', `ToolTipChs` = '受到的伤害降低${$w1}%。免疫昏迷效果。' WHERE `ID` = 800313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff至高战旗|r，持续$d，使$500299a1码范围内的队伍成员物理攻击的暴击伤害提高$500299s1%。
@ext:同时只能激活1面|cffffffff旗帜|r。:ext@', `ToolTipChs` = '移动速度降低 $800629s1%。每 $t3 秒造成 ${$m3+$ppl3+$AP*.004} 点物理伤害。' WHERE `ID` = 800346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '击晕一个敌人，每$t1秒造成${$m1+0+$sps*.55+$AP*.1}点暗影伤害，持续$802789d。


在你引导此法术期间，目标受到的所有来源的法术伤害提高$803746s1%。', `ToolTipChs` = '昏迷。每$t1秒受到${$w1}点暗影伤害。受到的伤害提高$803746s1%。' WHERE `ID` = 800432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffcfa6ff产生10点狂乱值|r
枯萎一个敌人，在$d内造成$o1点暗影伤害。每次伤害会使其受到周期性治疗效果降低$706913s1%，最多可叠加$?s301317[8][$706913u]层。', `ToolTipChs` = '每${$t1}秒造成${$w1}点暗影伤害，每次生效降低受到的治疗效果。' WHERE `ID` = 800446;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散恶毒的维克斯玛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '近战和远程自动攻击现在有 $h% 的几率施加 |cff66ccff散落星辰|r，并造成 ${$m2+0+0.1*$spa+0.07*$AP} 点奥术伤害。@s:804378:0@

@ext:与其他|cffffffff架势|r共享冷却时间。:ext@', `ToolTipChs` = '近战和远程自动攻击现在有$h%的几率施加|cff66ccff散落星辰|r并造成${$m2+$ppl2+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@' WHERE `ID` = 800510;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林卫者。', `ToolTipChs` = '$?s91774[地面速度提高${$w2}%。飞行速度提高310%][地面速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 800540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林卫者。', `ToolTipChs` = '地面速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 800541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林卫者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林卫者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800543;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜噬长者角鹿。', `ToolTipChs` = '$?s91774[地面速度提高${$w2}%。飞行速度提高310%][地面速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 800544;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜噬长者角鹿。', `ToolTipChs` = '地面速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 800545;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜噬长者角鹿。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜噬长者角鹿。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地污染者。', `ToolTipChs` = '$?s91774[地面速度提高${$w2}%。飞行速度提高310%][地面速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 800548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地污染者。', `ToolTipChs` = '地面速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 800549;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地污染者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800550;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地污染者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800551;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散危险者阿兹戈姆。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800552;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散复仇者沃拉卡尔。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800553;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散愤怒者戈穆尔。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800554;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散贪食者克拉格索尔。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的|cFFFFFFFF陆行鸟|r。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800593;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷灰色陆行鸟。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷象牙迅猛龙。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可骑乘的迅捷杂色迅猛龙。这是一种非常快的坐骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落长者角鹿。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 800649;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落长者角鹿。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 800650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落长者角鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800651;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落长者角鹿。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 800652;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾的血液爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r效果。][]' WHERE `ID` = 800774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
缔结血契，治疗一个友方目标${$m1+0+$SP*0.35+$SPI*0.25}点生命值，并对其施加|cffffffff鲜血仪式|r，效果会弹射至最多$i个附近盟友，每击中一个目标治疗效果递减。@s:706624:0@' WHERE `ID` = 800781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '轰击一名敌人，造成${$m1+0+$spfi*1.13}点火焰伤害$?s520884[，目标身上每有一个你的火焰法师周期性效果，伤害提高15%][]。' WHERE `ID` = 800792;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 800828;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从最多 $i 个位于 $a1 码范围内的敌人身上抽取血液，造成 ${$m1+0+$AP*0.18} 点暗影伤害，无视抗性。

每击中一个目标产生 $/10;359019s1 点符文能量。' WHERE `ID` = 801041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '进入独特的|cffa966f0诅咒形态或狂怒形态|r，持续$d，不会禁用|cffffffff凡躯形态|r技能$?s560073[，获得相当于你的精神值$s1%的法术伤害加成][]。

激活时，直接法术伤害会触发|cffffffff吸血盛宴|r，对敌人造成$801076s3%额外暗影伤害，并为你恢复相当于造成伤害50%的生命值。

@ext:处于|cffa966f0诅咒形态或狂怒形态|r时，你被视为恶魔。:ext@', `ToolTipChs` = '恶魔。激活期间，直接法术伤害会触发|cffffffff吸血盛宴|r，对敌人造成$801076s3%的额外暗影伤害，并为你恢复相当于造成伤害50%的生命值。' WHERE `ID` = 801076;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人发射冰霜锁链，每$t1秒造成${$801728m1+$801728ppl1+$spfr*0.35}点冰霜伤害，持续$d。

每次造成伤害时产生$/10;800344s2点符文能量。', `ToolTipChs` = '每$t1秒受到冰霜伤害。' WHERE `ID` = 801724;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$d内对最多$i个附近敌人造成${$801832m1*$<scalingbp>+$sph*0.25+$AP*0.15}点神圣伤害。
对亡灵敌人必定造成爆击。', `ToolTipChs` = '圣殿骑士的碎浪者对该目标的爆击几率提高$705255s1%。' WHERE `ID` = 801832;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放龙焰，对一名敌人造成${$m1+0+$spfi*0.48}点火焰伤害，并对最多${$x1-1}名附近额外敌人造成伤害。' WHERE `ID` = 801915;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 801978;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一个敌人，造成${$m1+0+$SP*1.05}点多彩伤害，并减少所有法术和技能冷却时间$802804s1秒。' WHERE `ID` = 802174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你自动招架下一次对你的攻击。持续5次攻击或$d。

当你消耗一层充能时，对攻击者造成${$m2+0}点伤害，并恢复${$501535m1+$501535ppl1+$AP*1}点生命值。', `ToolTipChs` = '招架几率提高100%。每次招架并消耗一层充能时，对攻击者造成${$m2+$ppl2}点伤害，并为你恢复${$501535m1+$501535ppl1+$AP*.15}点生命值。' WHERE `ID` = 802188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人冲锋，造成${$m2+0+$AP*0.09996}点物理伤害，并使其昏迷$d。', `ToolTipChs` = '昏迷。' WHERE `ID` = 802197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '立即摆脱任何定身或减速效果，并对移动减速效果免疫，持续 $d。' WHERE `ID` = 802198;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令你的|cffffffff暗影猎犬|r扑向敌方目标，进行两次攻击，共造成 ${$706332m2*$<scalingbp>2+$RAP*0.35} 点暗影伤害。' WHERE `ID` = 802273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '举起盾牌，引导$a1码内的盟友，使其受到的伤害降低$s1%，持续$d。', `ToolTipChs` = '受到的伤害降低 ${$w1}%。' WHERE `ID` = 802283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '向一名敌人投掷加重网，使其定身$d。效果持续期间，目标无法躲闪攻击。', `ToolTipChs` = '被定身。无法躲闪。' WHERE `ID` = 802304;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '血棘从一名盟友身上长出，持续$d，当被击中时对攻击者造成${$m1+0+$sps*0.035}点暗影伤害。

每半秒只能触发一次。', `ToolTipChs` = '对攻击者造成${$w1}点暗影伤害。' WHERE `ID` = 802313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔钢歼灭者。' WHERE `ID` = 802361;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔钢歼灭者。', `ToolTipChs` = '$?s91774[提高地面移动速度${$w2}%。提高飞行移动速度310%][提高地面移动速度${$w2}%。提高飞行移动速度280%]。' WHERE `ID` = 802362;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔钢歼灭者。', `ToolTipChs` = '提高地面移动速度${$w2}%。提高飞行移动速度${$w3}%。' WHERE `ID` = 802363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔钢歼灭者。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 802364;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔钢歼灭者。', `ToolTipChs` = '提高移动速度${$w2}%。' WHERE `ID` = 802365;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜寒歼灭者。' WHERE `ID` = 802366;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰霜噬咬歼灭者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 802367;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰霜噬咬歼灭者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 802368;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰霜噬咬歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802369;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰霜噬咬歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802370;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的亵渎歼灭者。' WHERE `ID` = 802371;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的污秽歼灭者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 802372;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的污秽歼灭者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 802373;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的污秽歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802374;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的污秽歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802375;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化歼灭者。' WHERE `ID` = 802376;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化歼灭者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 802377;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化歼灭者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 802378;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802379;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化歼灭者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 802380;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地守护者。' WHERE `ID` = 802381;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜寒长者角兽。' WHERE `ID` = 802382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地破坏者。' WHERE `ID` = 802383;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化角鹿。' WHERE `ID` = 802384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r。][]' WHERE `ID` = 802456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r。][]' WHERE `ID` = 802457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾的血液爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r。][]' WHERE `ID` = 802458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r。][]' WHERE `ID` = 802459;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r效果。][]' WHERE `ID` = 802460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '$?a524861[|cffff3232][|cffffffff]需要凡人之躯|r
沸腾之血爆发，对敌人造成${$m1+0+$sps*0.35}点暗影伤害，并为每个被击中的敌人产生怒气。$?s500107[

获得1层|cffffffff饥渴|r。][]' WHERE `ID` = 802461;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人造成$s1%武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 802553;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '粉碎一名敌人，造成$s1%的武器伤害外加${$m3+0}点伤害。

对$500945a1码内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 802554;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人造成$s1%武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 802555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人造成$s1%武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 802556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人造成$s1%武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 802557;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$d内灼烧一名敌人，造成${($d*1000/$T1)*($m1+0+$SP*.05)}点暗影烈焰伤害，最多叠加$u层。', `ToolTipChs` = '造成暗影烈焰伤害，持续一段时间。' WHERE `ID` = 802678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '撕裂敌人的灵魂，造成${$m1+0+$AP*.36+$sps*.297}点暗影伤害，使你的攻击在$573320d内无视其$573320s1%的护甲，并产生符文能量。' WHERE `ID` = 802731;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '刺击一名敌人，造成$s3%的武器伤害，并根据你的武器附加额外效果。

|cFFFFFFFF剑：|r触发$807967s1次额外自动攻击。

|cFFFFFFFF斧：|r必定造成暴击，伤害提高$542238s2%。

|cFFFFFFFF锤：|r无视目标$542265s1%的护甲。

|cFFFFFFFF长柄武器：|r额外刺击目标及其身后的敌人一次。' WHERE `ID` = 802738;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在目标位置制造一道火焰龙卷风，持续$d。

进入其范围内的敌人会受到${$803704m1+$803704ppl1+$spfi*.4}点火焰伤害，并被轻微击退。', `ToolTipChs` = '伤害并击退附近敌人。' WHERE `ID` = 802791;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每0.75秒对目标造成${$m1+0+$AP*.36}点暗影伤害，持续$d。效果结束时，目标额外受到${$530296m1+$530296ppl1+$AP*.45}点暗影伤害。', `ToolTipChs` = '每0.75秒造成${$m1+$ppl1+$AP*.36}点暗影伤害。持续时间结束时，该目标将受到${$530296m1+$530296ppl1+$AP*.45}点暗影伤害。' WHERE `ID` = 803039;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff激励鼓舞|r
猛击地面，对附近敌人造成${$m1+0+$AP*0.4}点物理伤害（伤害随防御等级提高），$?s572714[并使其施法速度降低$572714s1%，持续$572714d][]。

对受到|cffffffff列队阵型|r影响的敌人造成$803131s2%额外伤害。' WHERE `ID` = 803132;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '治疗目标$a1码范围内最多$i个友好的小队或团队成员，恢复${$m1+0+$SP*0.14+$AP*0.08}点生命值。' WHERE `ID` = 803160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cffffffff2层充能，15秒充能时间|r
向一名敌人投掷流星索，造成${$m2+0+$AP*.4}点神圣伤害，并使其移动速度降低$s1%，持续$d。', `ToolTipChs` = '移动速度提高60%。' WHERE `ID` = 803333;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在 $d 内对 $a1 码范围内最多 $i 个敌人造成 ${$801832m1+$801832ppl1+$sph*0.14+$AP*0.15} 点神圣伤害。', `ToolTipChs` = '受到的十字军银刃剑伤害提高${$w1}%。可叠加$u层。' WHERE `ID` = 803372;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成${$m1+0+$sps*.15+$AP*.1}点暗影伤害，并使目标从后续|cffffffff血肿|r效果中受到的伤害提高$s2%，可叠加$803392u层。根据造成的伤害产生怒气值。', `ToolTipChs` = '使你在后续受到 |cffffffff血肿|r 效果时承受的伤害提高 $S2%。' WHERE `ID` = 803392;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一名敌人，造成${$m1+0+$SP*1.05}点炫彩伤害，并使所有法术和技能的冷却时间缩短$802804s1%。' WHERE `ID` = 803407;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一名敌人，造成${$m1+0+$SP*1.05}点炫彩伤害，并使所有法术和技能的冷却时间缩短$802804s1%。' WHERE `ID` = 803408;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一名敌人，造成${$m1+0+$SP*1.05}点炫彩伤害，并使所有法术和技能的冷却时间缩短$802804s1%。' WHERE `ID` = 803409;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '湮灭一名敌人，造成${$m1+0+$SP*1.05}点炫彩伤害，并使所有法术和技能的冷却时间缩短$802804s1%。' WHERE `ID` = 803410;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。
盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803768;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。
盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与类似效果共享冷却时间。' WHERE `ID` = 803769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。
盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803770;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造$s1个|cffffffff骸骨圣物|r，恢复你缺失生命值的$803767s1%。
盟友每分钟只能使用一次|cffffffff骸骨圣物|r。与同类效果共享冷却时间。' WHERE `ID` = 803771;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803772;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803774;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。' WHERE `ID` = 803775;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1 |cffffffff冰封圣物匣|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物匣|r。' WHERE `ID` = 803776;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803777;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '制造一个$s1|cffffffff冰封圣物|r，恢复你缺失法力的$803773s1%。
盟友每分钟只能使用一次|cffffffff冰封圣物|r。' WHERE `ID` = 803778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '命令附近的盟友坚守阵地，使其免疫昏迷、迷惑、击退和抓取效果，持续$d。', `ToolTipChs` = '免疫瘫痪、迷惑、击退和抓取效果' WHERE `ID` = 803830;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '近战和远程自动攻击现在有 $h% 的几率施加 |cff66ccff散落星辰|r，并造成 ${$m2+0+0.1*$spa+0.07*$AP} 点奥术伤害。@s:804378:0@
@ext:与其他 |cffffffff架势|r 共享冷却时间。:ext@', `ToolTipChs` = '近战和远程自动攻击有$h%的几率施加|cff66ccff散落星辰|r，并造成${$m2+$ppl2+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@' WHERE `ID` = 803887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '近战和远程自动攻击现在有$h%的几率施加|cff66ccff散落星辰|r，并造成${$m2+0+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@
@ext:与其他|cffffffff架势|r共享冷却时间。:ext@', `ToolTipChs` = '近战和远程自动攻击有$h%的几率施加|cff66ccff散落星辰|r，并造成${$m2+$ppl2+0.1*$spa+0.07*$AP}点奥术伤害。@s:804378:0@' WHERE `ID` = 803888;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '冲向一名盟友，拦截下一次对其发起的近战攻击，并使你必定格挡下一次对你的攻击。持续$d。', `ToolTipChs` = '下一次针对你的近战攻击将改为攻击中间的守护者。' WHERE `ID` = 803895;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '猛击一名敌人，造成$s1%的武器伤害外加${$m3+0}点伤害。

对$500945a1码范围内的最多$500945i个敌人额外造成${$m2+$AP*0.35}点伤害。' WHERE `ID` = 803914;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501538T3秒受到${$501538m3+$501538ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501539T3秒受到${$501539m3+$501539ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。

@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d。范围内的附近敌人每$501540T3秒受到${$501540m3+$501540ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同时只能激活1面|cffffffff旌旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501541T3秒受到${$501541m3+$501541ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803934;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501542T3秒受到${$501542m3+$501542ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803935;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501543T3秒受到${$501543m3+$501543ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。

@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501544T3秒受到${$501544m3+$501544ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同时只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '投下一面|cffffffff勇气战旗|r，持续$d，范围内的附近敌人每$501545T3秒受到${$501545m3+$501545ppl3+$AP*0.04}点物理伤害，并且移动速度降低$800629s1%。
@ext:同一时间只能激活1面|cffffffff战旗|r。:ext@', `ToolTipChs` = '移动速度降低$800629s1%。每$t3秒造成${$m3+$ppl3+$AP*.004}点物理伤害。' WHERE `ID` = 803938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '标记一个敌方目标，并在距离其$807776a2码范围内时使你的速度提高$807775s1%，持续$d。造成伤害会打破该效果。

在追踪敌人时，你能看到附近所有潜行的敌人。

追踪人形生物会对其施加|cFFFFFFFF焦虑|r效果。@s:807776:0@', `ToolTipChs` = '被跟踪。' WHERE `ID` = 804054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '自动攻击有$h%的几率额外造成${$m3*$<scalingbp>+$AP*0.15}点暗影伤害。持续$d。', `ToolTipChs` = '攻击有一定几率造成额外的暗影伤害。$?s504903[急速提高${$504903m1}%。][]' WHERE `ID` = 804192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '祝福你和一名盟友，在 $d 内每 $t1 秒恢复其最大生命值的 $s1% 和你最大法力值的 $s2%。

同一时间只能影响 1 名盟友。', `ToolTipChs` = '祝福。每$t1秒为太阳祭司的目标恢复相当于你最大生命值${$w1}%的生命值，并为太阳祭司恢复${$w2}%的最大法力值。' WHERE `ID` = 804247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的 |cffffffff克苏恩之凝视|r$?s805606[ 或 |cFFFFFFFF湮灭光束|r][] 造成 $s1% 的额外伤害，最多叠加 $u 层。', `ToolTipChs` = '邪教徒的克苏恩凝视或湮灭光束对你造成的伤害提高${$w1}%。' WHERE `ID` = 804369;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '从敌人脚下召唤一根巨大的石笋，攻击该敌人及最多$?s706173[6][4]名附近敌人，造成${$m1+0+$spn*1.2675+$AP*0.12675}点物理伤害。

每命中一个目标产生$/10;681356s1点怒气。$?s92149[

产生1层|cffc6a36a大地塑形|r。][]

@ext:与其他|Cffffffff地震|r法术共享冷却时间。:ext@' WHERE `ID` = 804433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804463;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804464;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804465;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804466;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804467;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804468;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff66ccff消耗散落星辰|r
发射一支附魔箭矢，造成$s2%远程武器伤害，外加${$801977m1+$801977ppl1+$POWER1*.09}点奥术伤害，数值进一步受你的最大法力值加成。

|cFFFFFFFF月蚀：|r |cffff4500灼烧|r目标，在$561122d内造成$561122o1点魔焰伤害。受到你的|cFFFFFFFF星火术|r影响的敌人无法潜行。@s:804716:0@' WHERE `ID` = 804469;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每 $/1000;T1 秒你处于 |cffa966f0诅咒形态|r 中，将使你的 |cffffffff鲜血涌动|r 冷却时间减少 $/1000;804603s1 秒。' WHERE `ID` = 804602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在$d内恢复$o1点生命值和$o2点法力值。必须保持坐姿才能进食。', `ToolTipChs` = '随时间恢复$o1点生命值和$o2点法力值。' WHERE `ID` = 804762;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cFF66DDFF40级被动|r
使你的暗影法术伤害提高，相当于力量值的$s3%，并使你的法术命中几率提高，相当于力量值的$s1%。' WHERE `ID` = 805121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对一名敌人施加死亡之力，造成${$m1+0+$AP*.08}点暗影冰霜伤害，每$t1秒重复一次，持续$d，并产生符文能量。$?s707455[

如果目标生命值低于20%，此效果将持续生效，直至其死亡或经过$807418d。][]', `ToolTipChs` = '每$t1秒造成${$m1+$ppl1}点暗影伤害。' WHERE `ID` = 805190;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你受到的火焰伤害提高，且受到的治疗效果降低$803787s1%，持续$d。可叠加$u层。', `ToolTipChs` = '来自地精工程师的火焰伤害和受到的治疗效果降低$803787s1%。' WHERE `ID` = 805315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道奥术符文，使你在$d内造成的下一次直接魔法伤害额外造成$s1%的奥术伤害，每$807819t1秒触发一次，持续$807819d，并沉默目标$808020d。

可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害将额外造成807819d点奥术伤害。' WHERE `ID` = 805380;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一枚冰霜符文，使你在$d内的下一次直接魔法伤害造成相当于伤害值$s1%的冰霜伤害，并令敌人的移动速度降低$808022s1%，持续$808022d。

可在移动时使用。', `ToolTipChs` = '你在$d内的下一次直接魔法伤害会额外造成相当于伤害值${$w1}%的冰霜伤害，并使敌人的移动速度降低$808022s1%，持续$808022d。' WHERE `ID` = 805381;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将大地符文铭刻于掌心，使你在$d内造成的下一次直接魔法伤害击晕目标敌人，持续$807824d。

可在移动时使用。', `ToolTipChs` = '昏迷。' WHERE `ID` = 805382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$805410s2%武器伤害，外加${$805410m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$805410s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 805409;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '造成武器伤害加上${$m1+0+$SP*.15}点伤害。' WHERE `ID` = 805410;
UPDATE `coa_client_spell_description` SET `ToolTipChs` = '你的下一次野性之爪怒气消耗降低${$w1}，造成的伤害提高${$w3}。' WHERE `ID` = 805644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的|cff90ee90命令|r法术现在有$h%的几率返还部分符文能量消耗。' WHERE `ID` = 805649;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒挥击周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 805717;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每当你收割一个|cff5ee2ff收割之魂|r时，爆发出恐怖之力，在$805720d内对附近敌人造成${($805720d*1000/$805720T1)*($805720m1+$805720ppl1+$STA*0.035+$AP*0.05)}点法术暗影伤害。' WHERE `ID` = 805719;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使移动速度提高${$m1}%，急速提高${$m2}%，持续$d，可叠加$u层。', `ToolTipChs` = '每层使移动速度提高${$w1}%，急速提高${$w2}%。' WHERE `ID` = 806068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '周期性伤害现在有$h%的几率召唤$806087s1个|cffffffff腐臭者|r，它们会跑向敌人并在$807640t2秒后爆炸，造成${$500585m1+$500585ppl1+$SP*0.335}点瘟疫伤害。' WHERE `ID` = 806086;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在目标位置召唤安舍之光，持续$d。
在光芒范围内，友方受到的所有治疗效果提高$s3%，敌方受到你造成的伤害提高$s1%，并且每$t2秒会被一道|cffffffff太阳耀斑|R击中。@s:807175:0@', `ToolTipChs` = '内部的敌人受到来自太阳神官的伤害提高${$w1}%，并受到太阳耀斑的打击，每$t2秒造成${$m2+$ppl2+$SP*0.12}点圣火伤害。

内部的盟友受到所有来源的治疗效果提高${$w3}%。' WHERE `ID` = 806118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '猛力砸击一名敌人，移除所有伤害吸收或伤害免疫效果，并使其护甲降低$s1%，持续$d。', `ToolTipChs` = '护甲降低${$w1}%。' WHERE `ID` = 806220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '|cff8fff7a产生2点优势|r
召唤一群猎鹰攻击一名敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

@ext:将所有激活的召唤物转向攻击你的目标。:ext@' WHERE `ID` = 806345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '引导|cffffffff满足|r现在每$807124T2秒为$807219a1码范围内的所有盟友恢复${$807219m1+$807219ppl1+$bh*.2}点生命值，持续$807219d。' WHERE `ID` = 806382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r。

@ext:命令所有已激活的召唤物攻击你的目标。:ext@' WHERE `ID` = 806437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r。

@ext:命令所有已激活的召唤物攻击你的目标。:ext@' WHERE `ID` = 806438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成 $s3% 远程武器伤害外加 ${$m1+0} 点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续 $520588d。

获得1层|cff8fff7a优势|r。

@ext:将所有激活的召唤物转向攻击你的目标。:ext@' WHERE `ID` = 806439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r。

@ext:将所有已激活的召唤物转向攻击你的目标。:ext@' WHERE `ID` = 806440;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r效果。

@ext:命令所有已激活的召唤物攻击你的目标。:ext@' WHERE `ID` = 806441;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r。

@ext:将所有已激活的召唤物转向攻击你的目标。:ext@' WHERE `ID` = 806442;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一群猎鹰攻击敌人，造成$s3%远程武器伤害外加${$m1+0}点自然伤害，并召唤1只|cffffffff战鹰|r协助你，持续$520588d。

获得1层|cff8fff7a优势|r。

@ext:将所有已激活的召唤物转向攻击你的目标。:ext@' WHERE `ID` = 806443;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放毁灭性的重拳，造成${$m1+0+$RAP*.15}点火焰伤害。', `ToolTipChs` = '造成 ${$w1} 点火焰伤害。' WHERE `ID` = 806781;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以压倒性的力量猛击地面，对$i个$a1码范围内的敌人造成${$m1+0}点奥术伤害。' WHERE `ID` = 806782;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806840;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806841;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806842;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806843;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '以灵魂之怒横扫周围的敌人，造成${$m1+0+$AP*0.4}点暗影冰霜伤害，使其近战和远程攻击速度降低$572179s1%，持续$572179d，并产生符文能量。' WHERE `ID` = 806845;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道风之符文，使你在$d内的下一次直接魔法伤害令你免疫移动限制效果，并提高$807826s3%的移动速度，持续$807826d。

可在移动时使用。', `ToolTipChs` = '你的下一次直接魔法伤害会使你免疫移动限制效果，并在$807826d内提高$807826s3%的移动速度。' WHERE `ID` = 807013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570200s2%武器伤害，外加${$570200m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570200s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807269;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570201s2%武器伤害，外加${$570201m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570201s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570202s2%武器伤害，外加${$570202m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570202s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807271;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570203s2%武器伤害，外加${$570203m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570203s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807272;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570204s2%武器伤害，外加${$570204m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570204s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '释放旋转的|cffffffff破誓者|r，每$t1秒对附近敌人造成$570205s2%武器伤害，外加${$570205m1+$SP*0.3}点伤害，伤害受法术强度加成，$?s300512[并使受到的伤害降低$300512s2%][]，持续$d。

消耗你的|cffffffff誓约|r，每消耗一层造成额外伤害。', `ToolTipChs` = '每$t1秒旋转你的剑刃，对附近敌人造成武器伤害外加$570205s1点伤害。$?s300512[ 受到的伤害降低$300512s2%。][]' WHERE `ID` = 807274;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '蓄力发射一支强力箭矢，对一个敌人造成 $s2% 远程武器伤害外加 ${$m1+0+$RAP*0.4+$sps*0.3} 点伤害，并使其受到的治疗效果降低 $807316s1%，持续 $807316d。

 根据造成的伤害产生怒气。' WHERE `ID` = 807280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '蓄力发射一支强力箭矢，对一个敌人造成 $s2% 远程武器伤害外加 ${$m1+0+$RAP*0.4+$sps*0.3} 点伤害，并使其受到的治疗效果降低 $807316s1%，持续 $807316d。

 根据造成的伤害产生怒气。' WHERE `ID` = 807281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '蓄力发射一支强力箭矢，对一个敌人造成 $s2% 远程武器伤害外加 ${$m1+0+$RAP*0.4+$sps*0.3} 点伤害，并使其受到的治疗效果降低 $807316s1%，持续 $807316d。

 根据造成的伤害产生怒气。' WHERE `ID` = 807282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '蓄力发射一支强力箭矢，对一个敌人造成 $s2% 远程武器伤害外加 ${$m1+0+$RAP*0.4+$sps*0.3} 点伤害，并使其受到的治疗效果降低 $807316s1%，持续 $807316d。

 根据造成的伤害产生怒气。' WHERE `ID` = 807283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '蓄力发射一支强力箭矢，对一个敌人造成 $s2% 远程武器伤害外加 ${$m1+0+$RAP*0.4+$sps*0.3} 点伤害，并使其受到的治疗效果降低 $807316s1%，持续 $807316d。

 根据造成的伤害产生怒气。' WHERE `ID` = 807284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道奥术符文，使你在$d内造成的下一次直接魔法伤害额外造成$s1%的奥术伤害，每$807819t1秒触发一次，持续$807819d，并沉默目标$808020d。

可在移动时使用。', `ToolTipChs` = '您的下一次直接魔法伤害在807819d内额外造成奥术伤害。' WHERE `ID` = 807322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在你的手掌上铭刻一道奥术符文，使你在$d内造成的下一次直接魔法伤害额外造成$s1%的奥术伤害，每$807819t1秒触发一次，持续$807819d，并沉默目标$808020d。

可在移动时使用。', `ToolTipChs` = '您的下一次直接魔法伤害在807819d内额外造成奥术伤害。' WHERE `ID` = 807323;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '对$d快速射出6发箭矢，每发造成$807527s1%远程武器伤害外加${$807527m2+$807527ppl2}点物理伤害，并产生$/10;521228s1点怒气值和$521228s2%最大法力值。

可在移动时使用。', `ToolTipChs` = '引导六连射击。' WHERE `ID` = 807364;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你对敌人造成的物理伤害现在会赋予|cffffffff猩红饥渴|r，持续$805709d，最多叠加$807416u层。@s:807416:0@', `ToolTipChs` = '物理伤害现在会赋予|cffffffff猩红饥渴|r，叠加$805709u层。
在10层时使用|cffffffff谋杀|r会消耗所有层数，恢复${$805710m1+$805710ppl1+$AP*0.15}点生命值和${$805710m1+$805710ppl1}点法力值。' WHERE `ID` = 807415;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你受到的直接伤害或直接治疗产生1点|cFFFF9800太阳能量|r，并为最近的一名盟友恢复相当于$807750s1%治疗量的生命值。
|cffffffff完成|r：使治疗效果翻倍。
@ext:同时只能激活1个|cffffffff誓言|r。:ext@', `ToolTipChs` = '你受到的伤害或直接治疗现在为最近的一名盟友恢复 $807750s1% 的数值。' WHERE `ID` = 807547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑暗凤凰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 809917;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的寒冬漫游者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 809929;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在暮色森林创建一条通往|cFFFFFFFF暗影枝|r的|cffffffff梦境之路|r，使队伍和团队成员可以传送至该处。持续$d。' WHERE `ID` = 809937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在辛特兰创建一条通往|cFFFFFFFF暗影枝|r的|cffffffff梦境之路|r，使队伍和团队成员可以传送至该处。持续$d。' WHERE `ID` = 809938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散无头骑士的战马。该坐骑会根据你的骑术技能和所在区域改变形态。' WHERE `ID` = 848025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烬火幼龙。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能烬火幼龙。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红玉蝎缰绳。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900016;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恩佐斯恐怖巨蛇。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的圣光誓约龙鹰。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪光海岸潜猎者。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落邪光海岸潜猎者。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化邪光海岸潜猎者。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900022;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶恶邪光海岸潜猎者。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900023;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人信使。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珍品火鸡。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冠军火鸡。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的古怪火鸡。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阴暗火鸡。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血痕戈隆幼崽。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900036;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日隐戈隆幼崽。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900037;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炭拳戈隆幼崽。坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900038;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的裂爪戈隆幼崽。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900039;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲啸天者。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的守护飞翼。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨龙之心。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900042;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的卡鲁亚克冠角兽。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900043;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的浮波冠角兽。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的峭壁行者冠角兽。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900046;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰烬潘达利亚凤凰。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900047;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翡翠潘达利亚凤凰。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900048;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰潘达利亚凤凰。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900049;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红潘达利亚凤凰。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的至尊潘达利亚凤凰。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900051;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '将你变为一只玛卓克萨斯尸蝇。你的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900052;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的阿尔加里看守者战马。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900053;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的救赎时光龙。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的梦魇战驹。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900055;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能撕咬者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900056;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的通灵领主的运肉车。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900057;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的符文大师的魔法刃豹。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你可爱的天狐坐骑。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900063;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你翱翔的天狐坐骑。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900064;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你暮光的天狐坐骑。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$ww3}%。' WHERE `ID` = 900065;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你赤红的天狐坐骑。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 900066;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的夜石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900067;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的爱情魔女的扫帚。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天空魔女的轻风扫帚。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900069;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮光魔女的哥特扫帚。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900070;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银月城扫帚。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900071;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮色劫掠者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900080;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿劫掠者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900081;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的风暴劫掠者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900082;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血红劫掠者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900083;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白劫掠者。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900084;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灼热英勇。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900085;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的乔木绿角兽。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900086;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的重音绿角犀。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900087;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳绿角犀。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900088;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的活泼绿角犀。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900089;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的薰衣草绿角犀。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900090;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的忠诚林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900091;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的纯净林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900092;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的远古林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900093;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的长者林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900094;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缚根林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900095;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的原始林间爬行者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900096;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜落林间滑翔者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900097;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烬羽林间滑翔者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900098;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的花枝林间滑翔者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900099;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗枝林间滑翔者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900106;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的璀璨花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的活力花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的光辉花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的机敏花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的鲜艳花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的野性花瓣翼。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪蚀宗师之伴。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪蚀狼鹰。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大领主邪蚀战马。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪蚀寻路者。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪蚀预兆。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空领主邪蚀战马。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪蚀战争巨兽。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师邪蚀圆盘。此坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知魔怨风暴。该坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪火尖塔鹰。该坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀背古树。该坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900124;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的花背古树。该坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900125;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深渊巨兽。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900126;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深育深渊巨兽。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900127;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的变异深渊巨兽。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900128;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900129;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900131;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900132;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900133;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的砂岩公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900135;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白垩公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900136;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的余烬公羊石像。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900137;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗月丑角战马。坐骑速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '提高地面移动速度${$w2}%。' WHERE `ID` = 900138;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的跳跃丑角战马。坐骑速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '提高地面移动速度${$w2}%。' WHERE `ID` = 900139;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的疯狂丑角战马。坐骑速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '提高地面移动速度${$w2}%。' WHERE `ID` = 900140;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的诅咒丑角战马。坐骑速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '提高地面移动速度${$w2}%。' WHERE `ID` = 900141;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的斗士蛮兽。该坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 900143;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散夜之子魔刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900917;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的黑铁熔核犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900923;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的帕洛米诺马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的速返钳爪蟹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900947;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的骷髅迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900948;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的原始火焰剑齿虎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900949;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散嗜血战龙的铁质缰绳。' WHERE `ID` = 900950;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散嗜血战龙的铁制缰绳。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 900951;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散嗜血战龙的铁制缰绳。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900952;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散嗜血战龙的铁制缰绳。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900953;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散嗜血战龙的铁制缰绳。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900954;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散装甲黑曜石幼龙。' WHERE `ID` = 900955;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散装甲黑曜石幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 900956;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散装甲黑曜石幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900957;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散装甲黑曜石幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900958;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散装甲黑曜石龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900959;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散腐化的狞笑劫掠者。' WHERE `ID` = 900960;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散堕落狞笑掠夺者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 900961;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散堕落狞笑掠夺者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900962;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散堕落狞笑掠夺者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900963;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散堕落狞笑掠夺者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900964;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散其拉古尸蝇。' WHERE `ID` = 900965;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散上古其拉尸蝇。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%][地面移动速度提高${$w2}%。飞行移动速度提高280%]。' WHERE `ID` = 900966;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散上古其拉尸蝇。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 900967;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散上古其拉尸蝇。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900968;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散上古其拉尸蝇。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 900969;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散可骑乘的绞肉车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 900970;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰PL3型D.R.I.V.E卡丁车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 908072;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的0CN-DRFT型D.R.I.V.E卡丁车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 908073;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的GR-33N型D.R.I.V.E卡丁车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 908074;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的SC-4RL3T型D.R.I.V.E卡丁车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 908075;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的G-0LD型D.R.I.V.E卡丁车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 908076;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华贵蔚蓝孔雀。' WHERE `ID` = 911369;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄伟天蓝孔雀。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911370;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄伟天蓝孔雀。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911371;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄伟天蓝孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911372;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雄伟天蓝孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911373;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的璀璨晨光孔雀。' WHERE `ID` = 911374;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灿烂旭日孔雀。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911375;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灿烂旭日孔雀。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911376;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灿烂旭日孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911377;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灿烂旭日孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911378;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星夜暮光孔雀。' WHERE `ID` = 911379;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星光暮色孔雀。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911380;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星光暮色孔雀。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911381;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星光暮色孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911382;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星光暮色孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911383;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炫目月影孔雀。' WHERE `ID` = 911384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炫目月影孔雀。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911385;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炫目月影孔雀。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911386;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炫目月影孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炫目月影孔雀。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911388;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：火焰。' WHERE `ID` = 911389;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：火焰。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911390;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：火焰。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911391;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：火焰。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911392;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：火焰。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911393;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：冰霜。' WHERE `ID` = 911394;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：冰霜。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 911395;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：冰霜。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 911396;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：冰霜。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 911397;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱彩飞盘：冰霜。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911398;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：奥术。' WHERE `ID` = 911399;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：奥术。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。

大法师的棱光飞盘是第9赛季以太货箱的专属物品。' WHERE `ID` = 911400;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：奥术。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。

大法师的棱光飞盘是第9赛季的专属物品，可从虚灵货箱中获取。' WHERE `ID` = 911401;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：奥术。', `ToolTipChs` = '速度提高${$w2}%。

大法师的棱光圆盘是第9赛季以太宝箱的专属物品。' WHERE `ID` = 911402;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师棱光盘：奥术。', `ToolTipChs` = '速度提高${$w2}%。

大法师的棱光圆盘是第9赛季以太宝箱的专属物品。' WHERE `ID` = 911403;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散阿努雷洛斯。' WHERE `ID` = 911405;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安努雷洛斯。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911406;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安努雷洛斯。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911407;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安努雷洛斯。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911408;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散安努雷洛斯。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911409;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尼萨罗斯。' WHERE `ID` = 911410;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尼萨罗斯。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911411;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尼萨罗斯。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911412;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尼萨罗斯。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911413;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散尼萨罗斯。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911414;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散维尔达拉。' WHERE `ID` = 911415;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散薇达拉。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911416;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散薇达拉。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911417;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散薇达拉。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911418;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散薇达拉。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911419;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散卢米亚拉。' WHERE `ID` = 911420;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散卢米亚拉。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911421;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散卢米亚拉。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911422;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散卢米亚拉。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911423;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散卢米亚拉。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911424;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者狂野尖塔恐魔。' WHERE `ID` = 911425;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者野蛮尖塔恐魔。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911426;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者野蛮尖塔恐魔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911427;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者野蛮尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911428;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者野蛮尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911429;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者邪誓尖塔恐魔。' WHERE `ID` = 911430;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者邪缚尖塔恐魔。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911431;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者邪缚尖塔恐魔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者邪缚尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者邪缚尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者至尊尖塔恐魔。' WHERE `ID` = 911435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者至高尖塔恐魔。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者至高尖塔恐魔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911437;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者至高尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911438;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者至高尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911439;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者无痕尖塔恐魔。' WHERE `ID` = 911440;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者无痕尖塔恐魔。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 911441;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者无痕尖塔恐魔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 911442;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者无痕尖塔恐魔。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911443;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的背叛者无疤尖塔恐惧兽。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 911444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米克西·绒毛爪。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 912607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米克西·软爪。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 912608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米克西·滚爪。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 912609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米克西·茶簇。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 912610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米克西·窃酿者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 912611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日刃战骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 914191;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日刃龙鹰。' WHERE `ID` = 914192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日怒龙鹰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 914193;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日怒龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 914194;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日怒龙鹰。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 914195;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日怒龙鹰。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 914196;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的万花鳞片滑翔龙。' WHERE `ID` = 914893;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的万色蛇龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 914894;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的万色蛇龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 914895;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的万色蛇龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 914896;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的万色蛇龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 914897;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头赤红深渊鳐。' WHERE `ID` = 915432;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红深鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 915433;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红深鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 915434;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红深鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 915435;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红深鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 915436;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头竞技场冠军的猛虎。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 916057;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散竞技场冠军之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散竞技场冠军之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散竞技场冠军之虎。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的探险家丛林跳跃者。' WHERE `ID` = 916267;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的探险者丛林跳蛙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916268;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的探险者丛林跳蛙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916269;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的探险者丛林跳蛙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的探险者丛林跳蛙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916271;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗孢法力鳐。' WHERE `ID` = 916307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗孢法力鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗孢法力鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗孢法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916310;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗孢法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916311;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的莹光法力鳐。' WHERE `ID` = 916312;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的微光法力鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的微光法力鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916314;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的微光法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的微光法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的活力法力鳐。' WHERE `ID` = 916317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光法力鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光法力鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916320;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916321;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪耀法力鳐。' WHERE `ID` = 916322;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁法力鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916323;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁法力鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916324;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的闪烁法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916326;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪光法力鳐。' WHERE `ID` = 916327;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪辉法力鳐。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 916328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪辉法力鳐。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 916329;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪辉法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能法力鳐。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 916331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你猎手大师的凶猛狼鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 916540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你猎手大师的忠诚狼鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 916541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你猎手大师的凶暴狼鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 916542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暮光先驱者阿沙达尔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 917000;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶毒无人机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 921765;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚灵之力。该坐骑的速度会根据你的骑术技能和所处位置而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 924444;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 926024;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大法师巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 926025;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的守护者巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 926026;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翡翠，明光先知。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 928885;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的软玉，烬流信步者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 928886;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的瑾，翠浪逐波者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 928887;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炽天使战马。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 928889;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的轻度啃咬姜饼板。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 929761;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的轻度啃咬蓝莓姜饼板。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 929762;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的轻度啃咬草莓姜饼板。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 929763;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的轻度啃咬糖霜姜饼板。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 929764;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的轻度啃咬发霉姜饼板。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 929765;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 930913;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 933216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 933217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 933218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 933219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 933220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复仇角斗士的暴风幼龙。' WHERE `ID` = 933608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的复仇角斗士的风暴幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的复仇角斗士的风暴幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的复仇角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的复仇角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无畏角斗士的暴风幼龙。' WHERE `ID` = 933613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的无畏角斗士的风暴幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的无畏角斗士的风暴幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的无畏角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的无畏角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933617;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的残酷角斗士的暴风幼龙。' WHERE `ID` = 933618;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的残忍角斗士的风暴幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933619;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的残忍角斗士的风暴幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的残忍角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的残忍角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狂怒角斗士的暴风幼龙。' WHERE `ID` = 933623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的凶残角斗士的风暴幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933624;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的凶残角斗士的风暴幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933625;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的凶残角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933626;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残角斗士的风暴龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933627;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残角斗士的暴风幼龙。' WHERE `ID` = 933628;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的勇猛角斗士的风暴龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933629;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的勇猛角斗士的风暴龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933630;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的勇猛角斗士的风暴龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933631;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的勇猛角斗士的风暴龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933632;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的统御角斗士的风暴巨龙。' WHERE `ID` = 933633;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的主宰角斗士的风暴龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933634;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的主宰角斗士的风暴龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933635;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的主宰角斗士的风暴龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933636;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的主宰角斗士的风暴龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933637;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白风暴之爪。' WHERE `ID` = 933639;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白风暴之爪。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933640;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白风暴之爪。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933641;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白风暴之爪。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933642;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白风暴之爪。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933643;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白雷翼。' WHERE `ID` = 933644;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白雷翼。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 933645;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白雷翼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 933646;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白雷翼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933647;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白雷翼。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 933648;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠光蝴蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 935554;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的春之蝴蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 935555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红宝石蝴蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 935556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的午夜蝴蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 935557;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋季丰收猪。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 944449;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的春季丰收猪。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 944450;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的夏季丰收猪。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 944451;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬季丰收猪。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 944452;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙波须鱼。' WHERE `ID` = 947201;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙浪须。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 947202;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙浪须。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 947203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙浪须。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙浪须。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡鳍鱼。' WHERE `ID` = 947206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡沫鳍。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 947207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡沫鳍。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 947208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡沫鳍。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947209;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡沫鳍。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃鱼。' WHERE `ID` = 947211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 947212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 947213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 947215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔枢奥术师悬浮碟。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 952804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔枢缚法者悬浮碟。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 952805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔枢炎术师悬浮碟。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 952806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔枢辉光师悬浮碟。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 952807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 953377;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 953378;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 953379;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散红鼻长者角鹿鲁道夫索恩。' WHERE `ID` = 953674;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散红鼻鹿角驼——鲁道尔索恩。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 953675;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散红鼻鹿角驼——鲁道尔索恩。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 953676;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散红鼻鹿角驼——鲁道尔索恩。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 953677;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散红鼻鹿角驼——鲁道尔索恩。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 953678;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散竞技场冠军的猛虎。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 954280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '化身为蓝龙精华。' WHERE `ID` = 955203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '切换进入或退出蓝龙精华形态。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 955204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '切换进入或退出蓝龙精华形态。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 955205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '切换进入或退出蓝龙精华形态。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '切换进入或退出蓝龙精华形态。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '化身为玛蒂苟萨精华。' WHERE `ID` = 955208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在玛蒂苟萨的精华形态之间切换。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 955209;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在玛蒂苟萨的精华形态之间切换。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 955210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在玛蒂苟萨的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在玛蒂苟萨的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '化身为卡雷苟斯精华。' WHERE `ID` = 955213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在卡雷苟斯的精华形态之间切换。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 955214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在卡雷苟斯的精华形态之间切换。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 955215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在卡雷苟斯的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在卡雷苟斯的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '化身为安薇娜精华。' WHERE `ID` = 955218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在安薇娜的精华形态之间切换。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 955219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在安薇娜的精华形态之间切换。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 955220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在安薇娜的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '在安薇娜的精华形态之间切换。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 955222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔枢法师悬浮圆盘。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 955229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灾变角斗士的风暴巨龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 958020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 962475;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 962476;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的克索诺斯熔岩战马。该坐骑的速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 965045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为“海饼干”的战马。该坐骑会根据你的骑术技能和所在区域改变外观。' WHERE `ID` = 966002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散海饼干。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 966003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散海饼干。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 966004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂猎犬坐骑。该坐骑会根据你的骑术技能和所在区域改变外观。' WHERE `ID` = 966203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 966204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灵魂猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 966205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会变身为先知巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 970040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会变身为大法师巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 970041;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '教你学会变身为守护者巨鸦。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 970042;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的混沌铸就的恐惧之翼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 974101;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑暗游侠将军的恐惧之翼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 974102;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰天空猎手。' WHERE `ID` = 976012;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色天空潜猎者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 976013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色天空潜猎者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 976014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色天空潜猎者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 976015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色天空潜猎者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 976016;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥狱天空追猎者。' WHERE `ID` = 976017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界天行者。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 976018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界天行者。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 976019;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界天行者。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 976020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冥界天行者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 976021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狂野装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977203;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的野蛮装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977204;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977205;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狂犬装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977206;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶暴装甲咆哮者', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 977208;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 978312;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的铭文师信赖的寻路熊。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 978410;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为幽灵驼鹿的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵驼鹿。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵驼鹿。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为迷雾狐的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迷雾之狐。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为野蛮迅猛龙的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979860;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为迅捷滨岸陆行鸟的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为暗月熊的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为幽灵军马的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为艾露恩之泪的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '允许你变形为艾露恩之泪。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979871;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '允许你变形为艾露恩之泪。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散鼠骏马。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散鼠王战驹。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散鼠王战驹。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灰皮穆山兽。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 979876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灰皮穆山兽。此坐骑会根据你的骑术技能和所在位置变化。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979877;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散灰皮穆山兽。此坐骑会根据你的骑术技能和所在位置变化。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979878;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的徘徊古树' WHERE `ID` = 979879;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迷雾之狐。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979900;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散皇颚寡妇坐骑。该坐骑会根据你的骑术等级和所在区域改变形态。' WHERE `ID` = 979901;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散皇牙寡妇蛛。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979902;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散皇牙寡妇蛛。', `ToolTipChs` = '移动速度提高 ${$w2}%。' WHERE `ID` = 979903;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 982633;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 982634;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奇妙波须鱼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 983225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的华丽泡鳍鱼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 983226;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迷人喷泉鳃鱼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 983227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界云端翔龙。' WHERE `ID` = 983803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界云端翔龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 983804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界云端翔龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 983805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界云端翔龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 983806;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天界云端翔龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 983807;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984780;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散野蛮迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984850;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散野蛮迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984851;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散大战熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984852;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散大战熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984853;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗月熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗月熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984856;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984857;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迅捷海岸陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984858;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迅捷海岸陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984859;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迅捷斑马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984860;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散迅捷斑马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984861;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散魔法公鸡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984862;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散魔法公鸡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 984863;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为幽灵军马的坐骑。这种地面坐骑会根据你的骑术技能而变化。' WHERE `ID` = 985005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985006;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散幽灵战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散邪焰塔布羊坐骑。此坐骑会根据你的骑术技能和所在区域改变外观。' WHERE `ID` = 985350;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散邪焰塔布羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985351;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散邪焰塔布羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985352;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为厄运地狱火的战马。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 985353;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散末日地狱火。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985354;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散末日地狱火。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 985355;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散熔火恶犬坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988100;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散熔火恶犬坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988101;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散熔核猎犬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988102;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散熔核猎犬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988103;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为暗影邪能犬的战马。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988104;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗影地狱猎犬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988105;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散暗影地狱猎犬。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988106;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散至高岭角鹿坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散至高岭鹿角牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散至高岭鹿角牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988109;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散雪鬃土狼坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散雪地鬣狗。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散雪地鬣狗。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散狞笑劫掠者坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散咧嘴掠食者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散咧嘴掠食者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散神秘符文刃豹坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散秘法符文刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散秘法符文刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散西部荒野驴坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只西部荒野驴。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只西部荒野驴。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为勇猛战马的坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散英勇战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散英勇战马。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988124;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散名为灾厄怒骸的战马坐骑。该坐骑会根据你的骑术等级和所在区域改变外观。' WHERE `ID` = 988125;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或诅咒战骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988126;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或诅咒战骑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 988127;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使你的移动速度提高$s2%。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 991020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的机械小马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 991571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的废料场漫游者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 992089;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的废料场坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 992092;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的废料场漫游者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 992093;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '卡拉丁基础RE占位符', `ToolTipChs` = '卡拉丁基础RE占位符' WHERE `ID` = 997141;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的光明女妖战马。该坐骑的速度根据你的骑术技能和所在区域变化。', `ToolTipChs` = '地面速度提高${$w2}%.' WHERE `ID` = 997802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的病态女妖战马。该坐骑的速度根据你的骑术技能和所在区域变化。', `ToolTipChs` = '地面速度提高${$w2}%.' WHERE `ID` = 997803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的怪诞女妖战马。该坐骑的速度根据你的骑术技能和所在区域变化。', `ToolTipChs` = '地面速度提高${$w2}%.' WHERE `ID` = 997804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤和解散你的哀嚎女妖战马。该坐骑的速度根据你的骑术技能和所在区域变化。', `ToolTipChs` = '地面速度提高${$w2}%.' WHERE `ID` = 997805;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星触绒毛兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 998757;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这匹名为混沌符文刃豹的坐骑。该坐骑会根据你的骑术等级和所在区域改变形态。' WHERE `ID` = 999116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散混沌符文剑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 999117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散混沌符文剑。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 999118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尘衣恐狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000000;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金背云翔者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银羽云翔者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮羽云翔者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000011;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠簇云翔者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000012;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的玫羽云翔者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶魔角斗士的风暴巨龙。' WHERE `ID` = 1000017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶魔角斗士的风暴幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行移动速度提高310%。][地面移动速度提高${$w2}%。飞行移动速度提高280%。]' WHERE `ID` = 1000018;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶魔角斗士的风暴幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 1000019;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶魔角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 1000020;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的恶魔角斗士的风暴幼龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 1000021;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1000030;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 1002146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 1002147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 1002148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 1002149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的虚空鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的虚空鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1006007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的深渊鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的深渊鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1006008;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的翡翠鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的翡翠鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1006010;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的岩皮鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的岩皮鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1006111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰魔法之翼。' WHERE `ID` = 1010002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色魔翼。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1010003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色魔翼。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1010004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色魔翼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1010005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色魔翼。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1010006;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能腐化荒足兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1011390;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的糖果直升机。此坐骑的速度取决于你的骑术技能和所在区域。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1011559;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能野兽', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1014569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术束缚熔核犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1014570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日翼尖啸鹰。' WHERE `ID` = 1023210;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日曜尖塔之鹰。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1023211;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日曜尖塔之鹰。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1023212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日曜尖塔之鹰。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1023213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日曜尖塔之鹰。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1023214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银风狮鹫。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 1025307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装饰诺森德狮鹫。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1025808;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的高阶萨满的鹰巢狮鹫。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1025809;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰羽高地狮鹫。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1025810;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烬翼天际向导。该坐骑的速度会根据你的骑术等级和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1025811;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无头骑士的冰冷战马。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1039012;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无头骑士的食尸鬼战马。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1039013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无头骑士的燃烧战马。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1039014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无头骑士的神圣战马。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1039015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金皇家圣甲虫。' WHERE `ID` = 1057930;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色帝王圣甲虫。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1057931;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色帝王圣甲虫。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1057932;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色帝王圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057933;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色帝王圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057934;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝铜甲虫。

授予那些在麻烦发生前就察觉到的英雄。你的迅速报告确保了艾泽拉斯的冒险对所有玩家都公平有趣。保持警惕——你敏锐的目光将赢得特殊奖励！' WHERE `ID` = 1057935;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝铜色圣甲虫。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1057936;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝铜色圣甲虫。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1057937;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的警戒卫士。

授予那些在麻烦发生前就发现问题的英雄。你的迅速报告确保了艾泽拉斯的冒险对所有玩家都公平且有趣。保持警惕——你警觉的双眼将赢得特殊奖励！', `ToolTipChs` = '速度提高 ${$w2}%。

授予那些在麻烦发生前就发现问题的英雄。你及时的汇报确保了艾泽拉斯的冒险对所有玩家都公平且有趣。保持警惕——你敏锐的目光将赢得特殊奖励！' WHERE `ID` = 1057938;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝铜色圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057939;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝蓝宝石圣甲虫。' WHERE `ID` = 1057940;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝蓝宝石圣甲虫。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1057941;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝蓝宝石圣甲虫。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1057942;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝蓝宝石圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057943;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝蓝宝石圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057944;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝翡翠圣甲虫。' WHERE `ID` = 1057945;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝翡翠圣甲虫。', `ToolTipChs` = '$?s91774[使地面移动速度提高${$w2}%。使飞行移动速度提高310%。][使地面移动速度提高${$w2}%。使飞行移动速度提高280%。]' WHERE `ID` = 1057946;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝翡翠圣甲虫。', `ToolTipChs` = '使地面移动速度提高${$w2}%。使飞行移动速度提高${$w3}%。' WHERE `ID` = 1057947;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝翡翠圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057948;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的珠宝翡翠圣甲虫。', `ToolTipChs` = '使移动速度提高${$w2}%。' WHERE `ID` = 1057949;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空源生熔岩犬', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1096325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1102146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1102147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1102148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1102149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界闪光羽。' WHERE `ID` = 1110330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界闪光羽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1110331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界闪光羽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1110332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界闪光羽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1110333;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星界闪光羽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1110334;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1113819;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的始祖袋熊坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的始祖袋熊坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的始祖袋熊坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的始祖袋熊坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114061;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的硫磺猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的黑色元龙。' WHERE `ID` = 1114571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的黑色元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的黑色元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的黑色元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114574;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的黑色元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的蓝色元龙。' WHERE `ID` = 1114576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的蓝色元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114577;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的蓝色元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114578;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的蓝色元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的蓝色元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的琥珀元龙。' WHERE `ID` = 1114581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的琥珀元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114582;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的琥珀元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114583;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的琥珀元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114584;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的琥珀元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114585;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的翡翠元龙。' WHERE `ID` = 1114586;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的翡翠元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114587;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的翡翠元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114588;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的翡翠元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114589;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的翡翠元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114590;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的石英元龙。' WHERE `ID` = 1114591;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的石英元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114592;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的石英元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114593;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的石英元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114594;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的石英元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的红宝石元龙。' WHERE `ID` = 1114596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的红宝石元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的红宝石元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的红宝石元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的红宝石元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的紫水晶元龙。' WHERE `ID` = 1114601;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的紫水晶元龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1114602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的紫水晶元龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1114603;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的紫水晶元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的竞技场大师的紫晶元龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1114605;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝须。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1120802;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的流明刃须。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1120803;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银辉哨兵。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1120804;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1123214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的狂怒者弗拉伦多。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1128881;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的十字军恐角龙。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 1130113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1134767;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1134769;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫晶毁灭者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1138418;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的野生粉色雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1138419;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '变身为熊形态，使近战攻击强度提高$1101178s3点，装备提供的护甲值提高$1101178s1%，耐力提高$1101178s2%。同时保护施法者免受变形术效果影响，并允许使用多种熊形态技能。

变身行为将使施法者摆脱变形术和移动限制效果的影响。', `ToolTipChs` = '免疫变形效果。近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2点。' WHERE `ID` = 1142363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '变身为熊形态，使近战攻击强度提高$1101178s3点，装备提供的护甲值提高$1101178s1%，耐力提高$1101178s2%。同时保护施法者免受变形术效果影响，并允许使用多种熊形态技能。

变身行为将使施法者摆脱变形术和移动限制效果的影响。', `ToolTipChs` = '免疫变形效果。近战攻击强度提高$1178s3点，装备提供的护甲值提高$1178s1%，耐力提高$1178s2点。' WHERE `ID` = 1142387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝灭世者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1147207;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的可骑乘的阿彻鲁斯死亡战马。这是一种非常迅捷的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1148778;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无缚星噬者。该坐骑的速度取决于你的骑术技能和所在位置。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行移动速度提高${$w3}%。' WHERE `ID` = 1156655;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏的青铜钥匙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159337;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏的苔藓钥匙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏的奥术钥匙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159339;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏的暗影钥匙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159340;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散永恒宝藏的黄铜钥匙', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159341;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159342;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159347;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159348;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159349;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159350;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的侏儒“环保”飞机。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1159351;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1163412;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1163413;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1163414;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹银色战马作为坐骑。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1166906;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤一匹银色战马作为坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1166907;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的赤红死亡战马。这是一种速度非常快的坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1173313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的丛林鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的丛林鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1175594;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的角斗士的岩浆鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。', `ToolTipChs` = '召唤或解散你的角斗士的岩浆鳄鱼。此坐骑的移动速度会根据你的骑术技能和所处地点而变化。' WHERE `ID` = 1175595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1202146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1202147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1202148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '发出高频声波，迫使一只安其拉神庙地下的其拉作战坦克钻出地面。这只其拉虫服从召唤者。任何对骑手的敌对行为都会迫使坦克钻入地下。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1202149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的赤红熊猫人凤凰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1210595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑喙皮特。' WHERE `ID` = 1210596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑喙皮特。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1210597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑喙皮特。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1210598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑喙皮特。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑喙皮特。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的波利·罗杰。' WHERE `ID` = 1210601;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的波利·罗杰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1210602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的波利·罗杰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1210603;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的波利·罗杰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的波利·罗杰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210605;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的呱噪麻雀。' WHERE `ID` = 1210606;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的呱噪麻雀。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1210607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的呱噪麻雀。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1210608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的呱噪麻雀。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的呱噪麻雀。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坏血羽毛。' WHERE `ID` = 1210611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坏血羽毛。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1210612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坏血羽毛。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1210613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坏血羽毛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坏血羽毛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1210615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝天际追猎者。' WHERE `ID` = 1216310;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝天际追猎者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1216311;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝天际追猎者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1216312;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧空追猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1216313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧空追猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1216314;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的镉蓝追猎者。' WHERE `ID` = 1216315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的镉蓝追猎者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1216316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的镉蓝追猎者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1216317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的镉蓝追猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1216318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的镉蓝追猎者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1216319;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冷焰魔蛇。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1231384;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能魔蛇。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1231385;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的熔岩魔蛇。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1231386;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的熔火魔蛇。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1231387;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1234456;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1234457;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1234458;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。' WHERE `ID` = 1245284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1245285;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1245286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245287;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡维和者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡突击坦克。' WHERE `ID` = 1245289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡突击坦克。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1245290;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡突击坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1245291;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡突击坦克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡突击坦克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245293;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡执法单位。' WHERE `ID` = 1245294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡执法单位。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1245295;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡执法单位。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1245296;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡执法者单位。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245297;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的麦卡贡执法者单位。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1245298;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翡翠角鹰兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w2}%。' WHERE `ID` = 1287665;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的联盟电鳗。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1288502;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的部落电鳗。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1288503;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的棕色忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1299998;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的宁静忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1299999;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的怪异忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300000;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苔藓凋零忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300001;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日棘忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300002;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的星影忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300003;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炽焰忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300004;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的辉光忠诚龙鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。' WHERE `ID` = 1300005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散金色装甲风暴狮鹫。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1320257;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散青铜装甲风暴狮鹫。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1320258;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散黑色装甲风暴狮鹫。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1320259;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散银色装甲风暴狮鹫。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1320260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑曜石粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天蓝粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347233;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347234;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫晶粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的深红粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347236;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀粉碎者坦克。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1347237;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355341;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355342;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的晴空卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355343;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙色卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355344;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355345;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的雪白卡洛克。该坐骑的速度会根据你的骑术技能和所在区域而变化。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1355346;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的漂白骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1521477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的荒蹄骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1521479;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1521480;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗色骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1521499;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1529960;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日沐骨荒行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1554789;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀色荒芜践踏者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1555555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿玉色荒芜践踏者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1555999;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪恶灵魂扭曲器。' WHERE `ID` = 1591687;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪恶灵魂扭曲器。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1591688;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪恶灵魂扭曲器。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1591689;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪恶灵魂扭曲器。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1591690;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪魂扭曲者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1591691;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的源质龙。' WHERE `ID` = 1591692;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的源质龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1591693;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的源质龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1591694;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的源质龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1591695;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的源质龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1591696;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗槌龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625499;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀裂皮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625500;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿玉裂皮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625501;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红裂皮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625502;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的天蓝裂皮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625503;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散大工匠梅卡托克的机甲', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1625506;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散束缚的暴风雪', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1625507;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯红色幽灵骑手。' WHERE `ID` = 1701524;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯红色幽灵骑手。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701525;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯红色幽灵骑手。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯红色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701527;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯红色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯蓝色幽灵骑手。' WHERE `ID` = 1701529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯蓝色幽灵骑手。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯蓝色幽灵骑手。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯蓝色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯蓝色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701533;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯青色幽灵骑手。' WHERE `ID` = 1701534;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯青色幽灵骑手。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701535;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯青色幽灵骑手。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701536;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯青色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯青色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701538;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯紫色幽灵骑手。' WHERE `ID` = 1701539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯紫色幽灵骑手。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯紫色幽灵骑手。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯紫色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯紫色幽灵骑手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701543;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯黄色幽灵骑士。' WHERE `ID` = 1701544;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯黄色幽灵骑士。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701545;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯黄色幽灵骑士。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯黄色幽灵骑士。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯黄色幽灵骑士。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯绿色幽灵骑士。' WHERE `ID` = 1701549;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯绿色幽灵骑士。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701550;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯绿色幽灵骑士。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701551;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯绿色幽灵骑士。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701552;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伊芙斯绿色幽灵骑士。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701553;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坐骑之王，沙扎尔。' WHERE `ID` = 1701554;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坐骑之王，沙扎尔。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701555;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坐骑之王，沙扎尔。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坐骑之王，沙扎尔。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701557;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的坐骑之王，沙扎尔。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701558;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化虚空之翼。' WHERE `ID` = 1701560;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化虚空之翼。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701561;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化虚空之翼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701562;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化虚空之翼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701563;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化虚空之翼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701564;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能虚空之翼。' WHERE `ID` = 1701565;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能虚空之翼。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 1701566;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能虚空之翼。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 1701567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能虚空之翼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪能虚空之翼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 1701569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。' WHERE `ID` = 2540145;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。' WHERE `ID` = 2540146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 2540147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 2540148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 2540149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的神秘梦境奔行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 2540150;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷红色双足飞龙。这是一种非常迅捷的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 6725477;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的战士技能中不消耗法力的部分可在猫形态下使用，且不会解除变形。' WHERE `ID` = 9726361;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的德鲁伊技能中不消耗法力的部分可在猫形态下使用，且不会解除变形。' WHERE `ID` = 9726362;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的盗贼技能中不消耗法力的部分可在猫形态下使用，且不会解除变形。' WHERE `ID` = 9726363;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你的死亡骑士技能中不消耗法力的部分可在猫形态下使用，且不会解除变形。' WHERE `ID` = 9726364;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。' WHERE `ID` = 9930979;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9930980;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9930981;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931109;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。这是一种速度极快的坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的迅捷虚空幼龙坐骑。' WHERE `ID` = 9931112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的萨拉兰加之手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赫雷斯提莫拉克之手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931315;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尼尔加尼玛特之手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931316;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的飞升之手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931317;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的飞升之手。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931318;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暖阳绒毛兽。' WHERE `ID` = 9931327;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的渊誓战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931329;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的堕落战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魂缚阴鬃战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的圣所阴鬃战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽暗城瘟疫蝙蝠缰绳。', `ToolTipChs` = '移动速度提高$?s91774[310%]$?s33391[280%][$?s34091[100%][60%]]。' WHERE `ID` = 9931367;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑钢战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931520;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲刃牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931521;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型冷鼻野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931522;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石牙战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931523;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养刃牙野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931524;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的死牙邪能野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931525;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暴怒地狱野猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931526;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霜原战猪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931527;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的钴蓝原始恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931528;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的石板原始恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931529;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翡翠原始恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931530;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的霍里登的子嗣。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931531;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤红原始恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931532;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金原始恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931533;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍皮恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931534;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赞达拉恐角龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931535;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀蝎子。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931536;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰皮穆山兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931537;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的伽里昂之子。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931538;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的卡鲁亚克鲸骨滑翔机。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931539;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大型棕色龙龟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931540;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大型绿色龙龟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931541;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大型紫色龙龟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931542;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大型红色龙龟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931543;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的大型蓝色龙龟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931544;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的血蹄公牛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931545;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的枯皮踏崖者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931546;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苔原冰蹄。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931547;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养冰蹄。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931548;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的铁蹄毁灭者。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931549;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色骑乘山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931556;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的棕色骑乘山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931557;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色骑乘山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931558;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的勇士踏刃战车。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931559;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的督军死亡之轮。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931560;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石河兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931562;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苔皮河豚。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931563;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的泥背河兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931564;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养河豚。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931565;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑暗凤凰。', `ToolTipChs` = '提高移动速度。' WHERE `ID` = 9931567;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的斑驳草地践踏者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931568;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养草地践踏者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931569;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的影皮珠牙兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931570;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尘灰岩皮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931571;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲铁牙兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931572;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的尘鬃恐狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931573;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的炼狱恐狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931574;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的加恩夜嚎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931575;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的加恩钢颚。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931576;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的战歌凶牙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931577;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的装甲霜狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931578;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的铁甲战狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931579;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的烟灰色恐狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931580;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的迅捷霜狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931581;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯养咆哮者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931582;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川潮汐风暴。' WHERE `ID` = 9931591;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灵魂扭曲死亡行者。' WHERE `ID` = 9931592;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灵魂扭曲死亡行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931593;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灵魂扭曲死亡行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931594;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灵魂扭曲死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931595;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灵魂扭曲死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931596;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化畸变死亡行者。' WHERE `ID` = 9931597;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化畸变死亡行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931598;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化畸变死亡行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931599;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化畸变死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931600;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐化畸变死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931601;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复苏死亡行者。' WHERE `ID` = 9931602;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复苏死亡行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931603;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复苏死亡行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931604;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复苏死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931605;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的复苏死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931606;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪触死亡行者。' WHERE `ID` = 9931607;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪触死亡行者。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931608;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪触死亡行者。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931609;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪触死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931610;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪触死亡行者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931611;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散鲨鱼饵。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9931612;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川潮汐风暴。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931613;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川潮汐风暴。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931614;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川潮汐风暴。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931615;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冰川潮汐风暴。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931616;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色始祖幼龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9931620;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色始祖幼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9931621;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色始祖幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931622;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝色始祖幼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9931623;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的米西·莫斯凯维茨坐骑。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934005;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散军士。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934006;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的扫帚。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934007;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的扫帚。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934008;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的恐怖渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934009;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的恐怖渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934010;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的恐怖渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934011;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的恐怖渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934012;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的恐怖渡鸦。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934013;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的染病下水道老鼠。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934014;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的魔能刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934015;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的魔能刃豹。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934016;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的魔能刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934017;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的熔岩猛犸象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934027;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪火战马。' WHERE `ID` = 9934028;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的魔能刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934029;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的邪焰烬鳞龙。' WHERE `ID` = 9934030;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的邪火地狱犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934031;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的石化蜥蜴。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934037;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银色战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934038;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银色战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934039;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银色战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934040;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑色狐狼魔宠。' WHERE `ID` = 9934043;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的绿色狐狼魔宠。' WHERE `ID` = 9934044;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的灰色狐狼魔宠。' WHERE `ID` = 9934045;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的幽灵狐狼魔宠。' WHERE `ID` = 9934046;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的淡紫色狐狼魔宠。' WHERE `ID` = 9934047;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗红色狐狼魔宠。' WHERE `ID` = 9934048;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的浅红色狐狼魔宠。' WHERE `ID` = 9934049;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色狐狼魔宠。' WHERE `ID` = 9934050;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——邪焰风暴。' WHERE `ID` = 9934051;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——奥术风暴。' WHERE `ID` = 9934052;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——寒冰风暴。' WHERE `ID` = 9934053;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的先知之怒——大地风暴。' WHERE `ID` = 9934054;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的嗜血装甲恐蝠。' WHERE `ID` = 9934055;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的沐月灵猫。' WHERE `ID` = 9934057;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的鬣狗。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934058;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的鬣狗。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934059;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的鬣狗。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934060;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的鬣狗。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934061;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的鬣狗。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934062;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的公鸡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934067;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的公鸡。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934068;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934069;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934070;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934071;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934072;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934073;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934074;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934075;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934076;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的暗影猎犬。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934077;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的缠梦织者。' WHERE `ID` = 9934080;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的冬幕织梦者。' WHERE `ID` = 9934081;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蓝宝石吞咽者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934082;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赭石吞咽者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934083;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫水晶吞咽者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934084;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的主教吞咽者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934085;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐吞咽者。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934086;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的秋日织梦者。' WHERE `ID` = 9934087;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的乌褐风鹰。' WHERE `ID` = 9934088;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白色风鹰。' WHERE `ID` = 9934089;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的沃奎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934090;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的沃奎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934091;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的沃奎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934092;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的沃奎。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934093;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩猛犸。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934094;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩猛犸。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934095;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩猛犸。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934096;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩猛犸。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934097;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的平原行者驮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934098;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的平原行者驮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934099;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的平原行者驮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934100;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的平原行者驮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934101;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的平原行者驮兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934102;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你驯服的振翅蝶。' WHERE `ID` = 9934103;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的蔚蓝振翅蝶。' WHERE `ID` = 9934104;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿振翅蝶。' WHERE `ID` = 9934105;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙黄振翅蝶。' WHERE `ID` = 9934106;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的明黄振翅蝶。' WHERE `ID` = 9934107;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的侦察奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934108;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的侦察奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934109;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的侦察奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934110;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的侦察奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934111;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的侦察奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934112;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的战斗奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934113;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的战斗奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934114;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的战斗奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934115;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的战斗奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934116;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的战斗奥图克。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934117;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽焰蜥。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934118;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽焰蜥。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934119;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽焰蝾螈。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934120;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽焰蝾螈。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934121;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的炽焰蝾螈。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934122;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的熔岩蛞蝓。', `ToolTipChs` = '根据你的骑术技能，移动速度提高${$w2}%或${$w3}%。' WHERE `ID` = 9934123;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的熔岩蛞蝓。', `ToolTipChs` = '根据你的骑术技能，移动速度提高${$w2}%或${$w3}%。' WHERE `ID` = 9934124;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的熔岩蛞蝓。', `ToolTipChs` = '根据你的骑术技能，移动速度提高${$w2}%或${$w3}%。' WHERE `ID` = 9934125;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可骑乘的熔岩蛞蝓。', `ToolTipChs` = '根据你的骑术技能，移动速度提高${$w2}%或${$w3}%。' WHERE `ID` = 9934126;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩甲壳兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934127;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩甲壳兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934128;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩甲壳兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934129;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的熔岩甲壳兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934130;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的角刺兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934131;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的角刺兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934132;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的角刺兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934133;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的角刺兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934134;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的角刺兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934135;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长角雷脊兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934136;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长角雷脊兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934137;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长角雷脊兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934138;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长角雷脊兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934139;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的长角雷脊兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934140;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色狡蛇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934141;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色狡蛇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934142;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934143;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934144;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的自由狡蛇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934145;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的自由狡蛇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934146;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的自由狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934147;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的自由狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934148;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白狡蛇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934149;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白狡蛇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934150;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934151;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白狡蛇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934152;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金色狡蛇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934153;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金迅翼龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934154;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金迅翼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934155;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金迅翼龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934156;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑风鹰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934157;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑风鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934158;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934159;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934160;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红风鹰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934161;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红风鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934162;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934163;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934164;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的褐风鹰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934165;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的褐风鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934166;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的褐风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934167;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的褐风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934168;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白风鹰。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934169;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白风鹰。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934170;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934171;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的白风鹰。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934172;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯服掠光蝶。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934173;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯服掠光蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934174;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯服掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934175;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的驯服掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934176;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧蓝掠光蝶。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934177;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧蓝掠光蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934178;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧蓝掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934179;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的碧蓝掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934180;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿掠光蝶。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934181;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿掠光蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934182;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934183;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翠绿掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934184;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙黄掠光蝶。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934185;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙黄掠光蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934186;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙黄掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934187;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的橙黄掠光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934188;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色烁光蝶。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934189;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色烁光蝶。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934190;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色烁光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934191;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄色烁光蝶。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934192;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的北极熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934194;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的瘟疫熊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934195;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色梦魇兽。' WHERE `ID` = 9934196;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐梦魇兽。' WHERE `ID` = 9934197;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海蓝梦魇兽。' WHERE `ID` = 9934198;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日落梦魇兽。' WHERE `ID` = 9934199;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的银白梦魇兽。' WHERE `ID` = 9934200;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果藏家巴基。' WHERE `ID` = 9934212;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果囤积者哈米。' WHERE `ID` = 9934213;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果藏家巴基。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934214;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果藏家巴基。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934215;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果藏家巴基。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934216;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果藏家巴基。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934217;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果囤积者哈米。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934218;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果囤积者哈米。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934219;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果囤积者哈米。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934220;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散坚果囤积者哈米。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934221;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色梦魇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934222;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色梦魇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934223;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934224;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫色梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934225;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐梦魇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934226;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐梦魇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934227;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934228;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的赤褐梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934229;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海蓝梦魇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934230;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海蓝梦魇兽。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934231;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海蓝梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934232;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的海蓝梦魇兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934233;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日落梦魇兽。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934234;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日落梦魇。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934235;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日落梦魇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934236;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的日落梦魇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934237;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的希尔维安梦魇。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934238;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的希尔维安梦魇。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934239;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的希尔维安梦魇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934240;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的希尔维安梦魇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934241;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术灌注巨龙。' WHERE `ID` = 9934242;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术灌注巨龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934243;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术灌注巨龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934244;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术灌注巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934245;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的奥术灌注巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934246;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空吞噬巨龙。' WHERE `ID` = 9934247;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空吞噬巨龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934248;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空吞噬巨龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934249;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空吞噬巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934250;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的虚空吞噬巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934251;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影侵蚀巨龙。' WHERE `ID` = 9934252;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影侵蚀巨龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934253;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影侵蚀巨龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934254;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影侵蚀巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934255;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暗影侵蚀巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934256;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔力狂乱巨龙。' WHERE `ID` = 9934257;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔力狂乱巨龙。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934258;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔力狂乱巨龙。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934259;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔力狂乱巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934260;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的魔力狂乱巨龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934261;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散吱吱。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 9934264;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型咕噜。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934269;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型血鳍咕噜。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934270;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型岩池咕噜。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934271;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型蓝鳃咕噜。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934272;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的巨型泥鳍咕噜。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934273;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散老吉格斯沃斯。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934279;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的棱彩粘液刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934280;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的靛蓝粘液刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934281;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的紫罗兰粘液刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934282;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的猩红粘液刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934283;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的金黄粘液刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934284;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无情之刃。' WHERE `ID` = 9934285;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无情之刃。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934286;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无情之刃。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934287;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无情之刃。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934288;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的无情之刃。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934289;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的琥珀狐。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934291;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的暮光狐。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934292;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的林地狐。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934294;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的私人飞艇。' WHERE `ID` = 9934305;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的私人飞艇。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934306;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的私人飞艇。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934307;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的私人飞艇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934308;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的私人飞艇。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934309;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你被驯服的蝙蝠洛阿。' WHERE `ID` = 9934310;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你被驯服的蝙蝠洛阿。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934311;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你被驯服的蝙蝠洛阿。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934312;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你被驯服的蝙蝠洛阿。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934313;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你被驯服的蝙蝠洛阿。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934314;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散冰骨掠夺者。' WHERE `ID` = 9934325;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散塞莱斯特。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934326;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散塞莱斯特。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934327;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散塞莱斯特。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934328;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散塞莱斯特。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934329;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛格丝蒂。' WHERE `ID` = 9934330;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛格丝蒂。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934331;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛格丝蒂。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934332;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛格丝蒂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934333;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散玛格丝蒂。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934334;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的腐生融合怪。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934335;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散这头坐骑。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934336;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翱翔魔典。', `ToolTipChs` = '$?s91774[地面移动速度提高${$w2}%。飞行速度提高310%][地面移动速度提高${$w2}%。飞行速度提高280%]。' WHERE `ID` = 9934337;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翱翔魔典。', `ToolTipChs` = '地面移动速度提高${$w2}%。飞行速度提高${$w3}%。' WHERE `ID` = 9934338;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翱翔魔典。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934339;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翱翔魔典。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 9934340;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红色狡蛇兽。' WHERE `ID` = 13977835;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的自由狡蛇兽。' WHERE `ID` = 13977836;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残战蛛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977837;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残战蛛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977838;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的凶残战蛛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977839;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的血牙寡妇蛛。', `ToolTipChs` = '移动速度提高${$w2}%。' WHERE `ID` = 13977840;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的暗色驼鹿公牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977841;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的棕色驼鹿公牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977842;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的黑色驼鹿公牛。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977843;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的苍白狡蛇兽。' WHERE `ID` = 13977844;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黄金迅翼龙。' WHERE `ID` = 13977845;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的红风鹰。' WHERE `ID` = 13977846;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的黑风鹰。' WHERE `ID` = 13977847;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的翱翔魔典。' WHERE `ID` = 13977848;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的福虎——陆吾。' WHERE `ID` = 13977854;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散你的戒虎——狴犴。' WHERE `ID` = 13977855;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的杂色马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977868;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的未涂色机械陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977869;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的白山羊。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977870;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的条纹霜刃豹。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977871;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一头可供骑乘的灰色雷象。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977872;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的翡翠迅猛龙。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977873;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一匹可供骑乘的森林狼。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977874;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色陆行鸟。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977875;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的棕色科多兽。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977876;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '召唤或解散一只可供骑乘的蓝色骸骨战马。', `ToolTipChs` = '速度提高${$w2}%。' WHERE `ID` = 13977877;

-- End By leewheel
