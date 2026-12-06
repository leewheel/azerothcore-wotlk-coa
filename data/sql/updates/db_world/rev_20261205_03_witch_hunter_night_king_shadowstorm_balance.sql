-- By leewheel 20261206 合并上游夜王/暗影风暴平衡：707067 恢复走 Spell.dbc（DELETE 后不 INSERT），
-- 520278 伤害系数 -20%；补 DescriptionChs 中文槽。幂等：先 DELETE 再 INSERT。
DELETE FROM `coa_client_spell_description` WHERE `ID` IN (520278, 707067);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`, `DescriptionChs`, `ToolTipChs`) VALUES
(520278, 'Deals ${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08} Shadow damage to enemies within $a1 yds and heals you for 25% of the damage dealt.', '', '对$a1码内的敌人造成${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08}点暗影伤害，并为你恢复所造成伤害的25%。', '');
-- End By leewheel
