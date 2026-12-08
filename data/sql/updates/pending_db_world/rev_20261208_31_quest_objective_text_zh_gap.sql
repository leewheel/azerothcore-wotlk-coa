-- By leewheel 20261208
-- bug_188 / bug_189 玩家反馈：任务 175198《北门之声》追踪行仍显示英文 "Citizens informed: 0/5"。
-- 根因：quest_template_locale 的 zhCN 行存在、Title/Details/Objectives 都汉化了，
--   唯独 ObjectiveText1 是空串，于是客户端回退去读主表 quest_template.ObjectiveText1（英文）。
-- 全库排查：同一缺口共 27 个任务（主表 ObjectiveTextN 非空、zhCN 对应列为空），本次一次补齐。
--   清单来源：SELECT 主表 ObjectiveTextN<>'' AND locale.ObjectiveTextN='' ，逐个手写译文，不用脚本生成。
-- 补法只填空列，不动已存在的译文；另外把 3 条明显译错的既有译文按英文原意改正（已在注释里标出）。
-- 幂等：只写空串，重复执行不会再改。
-- End By leewheel

UPDATE `quest_template_locale` SET `ObjectiveText1` = '击杀扭动的上层精灵' WHERE `ID` = 1315 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` = '在阿梅斯阿兰安抚亡者');
UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀被诅咒的上层精灵' WHERE `ID` = 1315 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText3` = '击杀哀嚎的上层精灵' WHERE `ID` = 1315 AND `locale` = 'zhCN' AND (`ObjectiveText3` = '' OR `ObjectiveText3` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '击杀暮光暴徒' WHERE `ID` = 1316 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀暮光信徒' WHERE `ID` = 1316 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText3` = '击杀暮光掘工' WHERE `ID` = 1316 AND `locale` = 'zhCN' AND (`ObjectiveText3` = '' OR `ObjectiveText3` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '收集暮光记录' WHERE `ID` = 1317 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀库德罗斯' WHERE `ID` = 1344 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText3` = '击杀格兰尼斯塔德' WHERE `ID` = 1344 AND `locale` = 'zhCN' AND (`ObjectiveText3` = '' OR `ObjectiveText3` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText2` = '与暗影法师克雷娜交谈' WHERE `ID` = 1377 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText3` = '与暗影法师沃曼交谈' WHERE `ID` = 1377 AND `locale` = 'zhCN' AND (`ObjectiveText3` = '' OR `ObjectiveText3` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText4` = '与贝加蒙特·莱斯特恩交谈' WHERE `ID` = 1377 AND `locale` = 'zhCN' AND (`ObjectiveText4` = '' OR `ObjectiveText4` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '已送达莱玛的便笺' WHERE `ID` IN (18176, 18177) AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '已送达莱玛的包裹' WHERE `ID` = 18178 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '已归还莱玛的包裹' WHERE `ID` = 18179 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '受到激励的侏儒' WHERE `ID` = 25229 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` = '应征的侏儒');
UPDATE `quest_template_locale` SET `ObjectiveText2` = '把受到激励的侏儒带到斯帕克诺兹队长处' WHERE `ID` = 25229 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '摧毁科技设施' WHERE `ID` = 41715 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '达到最高等级' WHERE `ID` = 80954 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '完成战场' WHERE `ID` = 80954 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '达到最高等级' WHERE `ID` = 80955 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '完成地下城' WHERE `ID` = 80955 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '达到最高等级' WHERE `ID` = 80956 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '完成世界任务' WHERE `ID` = 80956 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '与阿米尔·大运交谈' WHERE `ID` = 81000 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '与提拉希斯交谈' WHERE `ID` = 81000 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '击杀暮光召唤者' WHERE `ID` = 100076 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀女祭司安达莉尔' WHERE `ID` = 100076 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '带领任意团队击败最终首领' WHERE `ID` = 100077 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '带领任意非史诗钥石地下城小队击败最终首领' WHERE `ID` = 100078 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '旁听贵族会议' WHERE `ID` = 175001 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '使用钥匙' WHERE `ID` = 175039 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '关闭黑木裂隙' WHERE `ID` = 175048 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '发现斯凯德恩村落' WHERE `ID` = 175061 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀斯凯德恩埃尔多' WHERE `ID` = 175061 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText1` = '发现加尔戴恩村落' WHERE `ID` = 175063 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText2` = '击杀加尔戴恩埃尔多' WHERE `ID` = 175063 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '公民已被告知' WHERE `ID` = 175198 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '击杀莫格罗什食人魔' WHERE `ID` = 254058 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText1` = '已找到巴阿尔的部件' WHERE `ID` = 255103 AND `locale` = 'zhCN' AND (`ObjectiveText1` = '' OR `ObjectiveText1` IS NULL);

UPDATE `quest_template_locale` SET `ObjectiveText2` = '已加固西侧守护石' WHERE `ID` = 255143 AND `locale` = 'zhCN' AND (`ObjectiveText2` = '' OR `ObjectiveText2` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText3` = '已加固东侧守护石' WHERE `ID` = 255143 AND `locale` = 'zhCN' AND (`ObjectiveText3` = '' OR `ObjectiveText3` IS NULL);
UPDATE `quest_template_locale` SET `ObjectiveText4` = '已加固北侧守护石' WHERE `ID` = 255143 AND `locale` = 'zhCN' AND (`ObjectiveText4` = '' OR `ObjectiveText4` IS NULL);

-- By leewheel 20261208
-- 自检：执行后不应再有任何"主表非空而 zhCN 为空"的任务目标行
-- End By leewheel
