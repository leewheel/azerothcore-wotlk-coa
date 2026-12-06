-- 2026-12-06 上游合并后补汉化：本次带进来三处玩家可见文本缺中文
-- 一、Guardian 技能说明：客户端由 SMSG_PATCH_SPELL 流式下发，DescriptionChs 直接决定玩家看到的字
--     涉及 21 个 ID（盾击/盾冲系列与小鼓手），原文分散在 rev_20261204_00 与 43 两个迁移里
-- 二、Naga Witch 978084 缺 creature_template_locale 中文名（同批的 978083 螃蟹已有）
-- 三、Edrim Skydong 分期说明 npc_text 9416001 缺 npc_text_locale
-- By leewheel 2026年12月6日

-- 一、技能说明中文列 DescriptionChs
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '使 |cFFFFFFFF冲锋|r 的冷却时间缩短 $/1000;s1 秒，并使其爆击几率提高 $s2%。' WHERE `ID` = 504383;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '施放 |cFFFFFFFF冲锋|r 后，你接下来的 3 次近战攻击将额外造成 ${$520651s1+$AP*0.1} 点魔法伤害，持续 $520651d。' WHERE `ID` = 520650;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '用盾牌撞击一名敌人，造成 ${$m1+0+$AP*0.42} 点物理伤害（受格挡值加成），并使目标的护甲降低 ${$807184m1}%，持续 $807184d，最多叠加 $807184u 次。' WHERE `ID` IN (573204,573205,573206,573207,573208,573209,573210,573211,802284);
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '用盾牌猛击一名敌人，造成 ${$m1+0+$AP*0.4} 点物理伤害。' WHERE `ID` IN (573286,573292,800311,802439,802440,802441,802442,802443);
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '每 $T1 秒散发一次 |cffffffff战争之声|r，对 $572612a1 码内的所有敌人造成 ${$572612m1+$572612ppl1+$AP*0.127449} 点魔法伤害。持续 $d。$B$B效果结束时，眩晕 $572329a1 码内的所有敌人，持续 $572329d。$B$B@ext:与 |cffffffff并肩作战|r 不叠加。:ext@' WHERE `ID` = 803956;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '散发光环，持续 $d，使队伍与团队成员受到的护甲提高 $s1。$B$B与同类效果不叠加。' WHERE `ID` = 807460;
UPDATE `coa_client_spell_description` SET `DescriptionChs` = '你 $a1 码内的盟友现在获得 $s1% 的几率抵抗疾病。' WHERE `ID` = 706636;

-- 二、Naga Witch 中文名（Kaldros 深破者的娜迦女巫）
DELETE FROM `creature_template_locale` WHERE `entry` = 978084 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(978084, 'zhCN', '娜迦女巫', '', 12340);
UPDATE `creature_template` SET `name` = 'Naga Witch' WHERE `entry` = 978084;

-- 三、Edrim Skydong 分期开放说明中文
DELETE FROM `npc_text_locale` WHERE `ID` = 9416001 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `text0_0`) VALUES
(9416001, 'zhCN', '你好，$n。我是艾德林·天空之歌，大秘境钥石的守护者。$B$B钥石还在沉睡，它们开启的试炼对你们来说还太早。我这里暂时没有你要的东西：没有钥石，没有升级，也没有大秘境的货品。$B$B等钥石苏醒之后再来找我，我很乐意与你交易。');
