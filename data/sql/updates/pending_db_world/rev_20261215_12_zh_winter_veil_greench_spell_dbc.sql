-- 冬幕节「可憎的绿皮怪」事件 15 条自定义法术的 spell_dbc 中文槽（Name/Description/AuraDescription）
-- 上游 rev_20261209_00_winter_veil_greench.sql 只给 spell_dbc 写了 enUS 槽，zhCN 槽为空：
-- 服务端运行期按会话语言 SEL 列下发，中文客户端会在技能提示里看到英文法术名与英文说明。
-- 只写 zhCN 槽，绝不碰 enUS（服务端/机器人仍用 enUS 取名施法）。
-- 占位符 $s1 / $s2 / $d 与颜色/加粗标记原样保留。
-- 幂等：按主键 UPDATE。
-- By leewheel 2026年12月15日

-- ==================== 法术名 zhCN ====================
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '煤块' WHERE `ID` = 9426000;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '煤尘' WHERE `ID` = 9426001;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '心脏缩小' WHERE `ID` = 9426002;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '炸弹机器人爆炸' WHERE `ID` = 9426003;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '节日欢愉' WHERE `ID` = 9426004;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '礼物炸弹' WHERE `ID` = 9426005;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '拐杖糖套索' WHERE `ID` = 9426006;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '礼物包装' WHERE `ID` = 9426007;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '雪崩' WHERE `ID` = 9426008;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '肚皮飞扑' WHERE `ID` = 9426010;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '雪球弹幕' WHERE `ID` = 9426011;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '暴风雪' WHERE `ID` = 9426012;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '耍脾气' WHERE `ID` = 9426013;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '小绿皮怪' WHERE `ID` = 9426014;
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '暴风雪' WHERE `ID` = 9426016;

-- ==================== 法术说明 zhCN ====================
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '投出一块煤块，将目标击倒并使其沾满煤尘。' WHERE `ID` = 9426000;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '每次叠加使受到的治疗降低 5%。' WHERE `ID` = 9426001;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你的心脏缩小了三圈。走到冬幕节树旁即可让它恢复原样。' WHERE `ID` = 9426002;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '爆炸，对附近的敌人造成伤害。' WHERE `ID` = 9426003;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '造成的伤害提高 10%。' WHERE `ID` = 9426004;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '被偷走的礼物发生了爆炸。' WHERE `ID` = 9426005;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '趁雪橇俯冲下来时套住套着挽具的驯鹿。' WHERE `ID` = 9426006;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '被包在礼物里，直到有人把它拆开。' WHERE `ID` = 9426007;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '大雪不断落在团队头顶。' WHERE `ID` = 9426008;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '重重砸进雪堆，对 40 码内的敌人造成冰霜伤害。距离越近伤害越高。' WHERE `ID` = 9426010;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '投出一颗巨大的雪球，对 8 码内的敌人造成冰霜伤害并使其减速。' WHERE `ID` = 9426011;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '雪块砸向雪橇下方的所有人。' WHERE `ID` = 9426012;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '暴怒跺地，对 50 码内的敌人造成冰霜伤害并将其击退。' WHERE `ID` = 9426013;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '召唤一只小绿皮怪。它对此可不太高兴。' WHERE `ID` = 9426014;
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '雪块砸向雪橇下方的所有人。' WHERE `ID` = 9426016;

-- ==================== 光环提示 zhCN（ToolTip） ====================
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '受到的治疗降低 $s1%，承受的伤害提高 $s2%。' WHERE `ID` = 9426001;
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '体型缩小，承受的伤害提高 $s2%。' WHERE `ID` = 9426002;
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '造成的伤害提高 $s1%。' WHERE `ID` = 9426004;
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '昏迷。' WHERE `ID` = 9426007;
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '每 2 秒受到 $s1 点冰霜伤害。' WHERE `ID` = 9426008;
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '移动速度降低 $s2%。' WHERE `ID` = 9426011;

-- End By leewheel
