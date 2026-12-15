-- 冬幕节「可憎的绿皮怪」事件汉化（creature_template / npc_text / creature_text / gameobject / item）
-- 上游 rev_20261209_00_winter_veil_greench.sql 只给英文原文与英文名，按规则不改上游 SQL 原文，
-- 中文另建本文件，全部写 locale 表（zhCN），英文主表保持上游原样。
-- 幂等：先按主键/条件删 zhCN，再插入，可重复执行。
-- By leewheel 2026年12月15日

-- ==================== 生物名 zhCN ====================
DELETE FROM `creature_template_locale` WHERE `entry` BETWEEN 9426000 AND 9426099 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`, `VerifiedBuild`) VALUES
(9426000, 'zhCN', '可憎的绿皮怪', '冬幕节窃贼', 0),
(9426001, 'zhCN', '冬幕节爸爸', '', 0),
(9426002, 'zhCN', '被盗的雪橇', '', 0),
(9426003, 'zhCN', '驯鹿梅森', '', 0),
(9426004, 'zhCN', '套着挽具的驯鹿', '', 0),
(9426005, 'zhCN', '套着挽具的驯鹿', '', 0),
(9426006, 'zhCN', '套着挽具的驯鹿', '', 0),
(9426007, 'zhCN', '获救的驯鹿', '', 0),
(9426008, 'zhCN', '地精炸弹机器人', '', 0),
(9426009, 'zhCN', '包裹的礼物', '', 0),
(9426010, 'zhCN', '小绿皮怪', '', 0),
(9426011, 'zhCN', '礼物炸弹', '', 0),
(9426012, 'zhCN', '绿皮怪小鬼', '', 0),
(9426013, 'zhCN', '可憎的蛮兵', '', 0),
(9426014, 'zhCN', '暴躁的雪人', '', 0),
(9426015, 'zhCN', '被盗的雪橇', '', 0),
(9426016, 'zhCN', '礼物炸弹圈', '', 0);

-- ==================== 生物对话与喊话 zhCN ====================
-- npc_text 9426000 是冬幕节爸爸的对话（gossip 菜单 9426000 对应的文本），写 npc_text_locale。
DELETE FROM `npc_text_locale` WHERE `ID` = 9426000 AND `Locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `Locale`, `Text0_0`) VALUES
(9426000, 'zhCN', '绿皮怪正乘着我那辆被盗的雪橇在湖面上空盘旋，我的驯鹿被套在雪橇上！把它从天上打下来，它的喽啰就会朝你扑来。趁它俯冲下来时，抓起拐杖糖套索，把我的驯鹿解救出来。');

-- creature_text 是绿皮怪与冬幕节爸爸的台词，客户端按 BroadcastTextId=0 直接显示 Text 原文，写 creature_text_locale。
DELETE FROM `creature_text_locale` WHERE `CreatureID` BETWEEN 9426000 AND 9426099 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES
(9426000, 0, 0, 'zhCN', '你来晚啦！艾泽拉斯所有的礼物现在都归我了！'),
(9426000, 1, 0, 'zhCN', '驯鹿们！到我身边来！看看他们敢不敢上来跟我打！'),
(9426000, 2, 0, 'zhCN', '我的雪橇！你弄坏了我漂亮的偷来的雪橇！'),
(9426000, 3, 0, 'zhCN', '停下……停下！我的心脏……它好像……变大了三圈。拿去吧。把礼物都拿回去。'),
(9426000, 4, 0, 'zhCN', '够了！感受一下寒冬真正的分量吧！'),
(9426001, 0, 0, 'zhCN', '部落与联盟的英雄们！绿皮怪抢走了我的雪橇和驯鹿。求求你们，帮我夺回来！'),
(9426001, 1, 0, 'zhCN', '谢谢你们，朋友们。冬幕节得救了！收下这些礼物吧，这是你们应得的。'),
(9426001, 2, 0, 'zhCN', '它在那儿！英雄们，把它从天上打下来，解救我的驯鹿！');

-- ==================== 可交互物件名 zhCN ====================
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (9426000, 9426001, 9426002) AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `VerifiedBuild`) VALUES
(9426000, 'zhCN', '冬幕节树', '', 0),
(9426001, 'zhCN', '拐杖糖套索', '', 0),
(9426002, 'zhCN', '可疑的礼物', '', 0);

-- ==================== 物品名与说明 zhCN ====================
DELETE FROM `item_template_locale` WHERE `ID` IN (9426000, 9426001, 9426002) AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES
(9426000, 'zhCN', '拐杖糖套索', '趁雪橇俯冲下来时，对套着挽具的驯鹿使用。', 0),
(9426001, 'zhCN', '绿皮怪归还的礼物', '被绿皮怪偷走，又连本带利地还了回来。', 0),
(9426002, 'zhCN', '小绿皮怪', '暴躁、矮小、绿油油的。', 0);

-- ==================== 技能说明中文列 ====================
-- 上游在 coa_client_spell_description 写的是英文 Description/ToolTip；
-- 本服核心按语言下发，中文会话读 DescriptionChs / ToolTipChs 两列，英文列保持上游原文不动。
-- 占位符 $s1 / $s2 / $d 与彩色代码一律原样保留。
-- 用 ON DUPLICATE KEY UPDATE 只补中文两列：英文列以 rev_20261209_00 建成的行为准，不重复覆盖。
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `DescriptionChs`, `ToolTip`, `ToolTipChs`) VALUES
(9426000, 'Hurls a lump of coal, knocking the target down and covering them in Coal Dust.', '投出一块煤块，将目标击倒并使其沾满煤尘。', NULL, NULL),
(9426001, 'Healing received reduced by 10% and damage taken increased by 10% per application.', '每次叠加使受到的治疗降低 10%，承受的伤害提高 10%。', 'Healing received reduced by $s1% and damage taken increased by $s2%.', '受到的治疗降低 $s1%，承受的伤害提高 $s2%。'),
(9426002, 'Your heart shrinks three sizes. Reach a Winter Veil tree to make it grow back.', '你的心脏缩小了三圈。走到冬幕节树旁即可让它恢复原样。', 'Size reduced and damage taken increased by $s2%.', '体型缩小，承受的伤害提高 $s2%。'),
(9426003, 'Explodes, damaging nearby enemies.', '爆炸，对附近的敌人造成伤害。', NULL, NULL),
(9426004, 'Damage done increased by 10%.', '造成的伤害提高 10%。', 'Damage done increased by $s1%.', '造成的伤害提高 $s1%。'),
(9426005, 'A stolen present explodes.', '被偷走的礼物发生了爆炸。', NULL, NULL),
(9426006, 'Lasso a harnessed reindeer while the sleigh swoops low.', '趁雪橇俯冲下来时套住套着挽具的驯鹿。', NULL, NULL),
(9426007, 'Wrapped in a present until someone breaks it open.', '被包在礼物里，直到有人把它拆开。', 'Stunned.', '昏迷。'),
(9426008, 'Snow keeps falling on the raid.', '大雪不断落在团队头顶。', 'Taking $s1 Frost damage every 2 sec.', '每 2 秒受到 $s1 点冰霜伤害。'),
(9426010, 'Slams into the snow, dealing Frost damage to enemies within 40 yards. Closer enemies take more.', '重重砸进雪堆，对 40 码内的敌人造成冰霜伤害。距离越近伤害越高。', NULL, NULL),
(9426011, 'Hurls a giant snowball that deals Frost damage and slows enemies within 8 yards.', '投出一颗巨大的雪球，对 8 码内的敌人造成冰霜伤害并使其减速。', 'Movement speed reduced by $s2%.', '移动速度降低 $s2%。'),
(9426012, 'Ice falls from the sky, dealing Frost damage to enemies within 8 yards.', '冰块从天而降，对 8 码内的敌人造成冰霜伤害。', NULL, NULL),
(9426013, 'Stomps in a rage, dealing Frost damage to enemies within 50 yards and knocking them back.', '暴怒跺地，对 50 码内的敌人造成冰霜伤害并将其击退。', NULL, NULL),
(9426014, 'Summons a Little Greench. He is not happy about it.', '召唤一只小绿皮怪。它对此可不太高兴。', NULL, NULL),
(9426016, 'Ice falls from the sky over the area.', '冰块从天而降，覆盖整片区域。', NULL, NULL)
ON DUPLICATE KEY UPDATE `DescriptionChs` = VALUES(`DescriptionChs`), `ToolTipChs` = VALUES(`ToolTipChs`);

-- End By leewheel
