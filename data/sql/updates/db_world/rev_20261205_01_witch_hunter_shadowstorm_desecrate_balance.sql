-- By leewheel 20261206 合并上游 Witch Hunter 暗影风暴/亵渎平衡；保留英文槽，
-- 补 DescriptionChs/ToolTipChs 中文槽（玩家可见技能描述必须汉化）。幂等：先 DELETE 再 INSERT。
DELETE FROM `spell_cone` WHERE `ID` = 680518;
INSERT INTO `spell_cone` (`ID`, `ConeDegrees`) VALUES (680518, 90);

DELETE FROM `coa_client_spell_description` WHERE `ID` IN (520277, 520278, 802280, 680612, 680613, 680614, 680615, 707067);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(520277, 'Damage dealt by |CffffffffPommel Smash|r now has a $h% chance to trigger a |cffffffffShadowstorm|r.\r\n\r\nCasting |cffffffffDesecrate|r triggers |cffffffffShadowstorm|r (3 sec cooldown).@s:520278:0@', '', '|Cffffffff剑柄猛击|r造成的伤害现在有$h%几率触发|cffffffff暗影风暴|r。\r\n\r\n施放|cffffffff亵渎|r会触发|cffffffff暗影风暴|r（3秒冷却）。@s:520278:0@', ''),
(520278, 'Deals ${$m1*$<scalingbp>+$SP*0.3+$AP*.1} Shadow damage to enemies within $a1 yds and heals you for 25% of the damage dealt.', '', '对$a1码内的敌人造成${$m1*$<scalingbp>+$SP*0.3+$AP*.1}点暗影伤害，并为你恢复所造成伤害的25%。', ''),
(802280, 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.', '', '打击敌人，造成$s2%的武器伤害外加${$m1+0}点伤害（随招架等级提升），并为你恢复所造成伤害的70%。', ''),
(680612, 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.', '', '打击敌人，造成$s2%的武器伤害外加${$m1+0}点伤害（随招架等级提升），并为你恢复所造成伤害的70%。', ''),
(680613, 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.', '', '打击敌人，造成$s2%的武器伤害外加${$m1+0}点伤害（随招架等级提升），并为你恢复所造成伤害的70%。', ''),
(680614, 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.', '', '打击敌人，造成$s2%的武器伤害外加${$m1+0}点伤害（随招架等级提升），并为你恢复所造成伤害的70%。', ''),
(680615, 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.', '', '打击敌人，造成$s2%的武器伤害外加${$m1+0}点伤害（随招架等级提升），并为你恢复所造成伤害的70%。', ''),
(707067, '|cffffffffNoctis Blade|r now consumes |cffffffffShadow Brand|r to deal 30% increased damage.', '', '|cffffffff暗夜之刃|r现在会消耗|cffffffff暗影烙印|r，使伤害提高30%。', '');
-- End By leewheel
