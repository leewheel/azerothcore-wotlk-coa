-- By leewheel 20261129
-- COA 缺失表补全（acore_world）：发布端整合包自带的 acore_world 库比开发库少下面这些表，
-- 本脚本补齐 7 张（含数据），全部 CREATE TABLE IF NOT EXISTS + INSERT IGNORE，可重复执行。
--
--   coa_boss             副本首领狂暴计时（7 行）
--   coa_boss_flex        首领血量按难度与人数缩放（87 行）
--   coa_boss_schedule    首领技能排程（40 行）
--   coa_world_boss       世界首领血量（7 行）
--   coa_spell_fix        首领技能数值修正（5 行）
--   charsections_dbc     CharSections.dbc 的库表镜像（空表，代码经 DBCStores 加载 CharSections.dbc）
--   emotetextsound_dbc   EmotesTextSound.dbc 的库表镜像（空表）
--
-- 另两张会直接导致启动崩溃的表已由同批脚本创建：
--   coa_dungeon_spell_radius                    → rev_20261129_101_stockade_dextren_bladestorm.sql
--   coa_item_purchase_requires_realm_level_60   → rev_20261129_102_coa_item_purchase_requires_realm_level_60.sql
--
-- 数据来源：3395 开发库 mysqldump 导出后逐行核对，未做任何改写。

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `coa_boss` (
  `entry` int unsigned NOT NULL,
  `boss_id` int unsigned NOT NULL COMMENT 'encounter index in the instance script',
  `berserk_ms` int unsigned NOT NULL DEFAULT '0' COMMENT '0 never',
  `comment` varchar(128) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12118,0,0,'Lucifron');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12259,2,0,'Gehennas');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12057,3,0,'Garr');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12264,4,0,'Shazzrah');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12056,5,0,'Baron Geddon');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (12098,6,0,'Sulfuron Harbinger');
INSERT IGNORE INTO `coa_boss` (`entry`, `boss_id`, `berserk_ms`, `comment`) VALUES (11988,7,0,'Golemagg the Incinerator');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `coa_boss_flex` (
  `entry` int unsigned NOT NULL COMMENT 'base creature entry',
  `hp_d0` int NOT NULL DEFAULT '0' COMMENT 'health per player, Normal; 0 no flex',
  `hp_d1` int NOT NULL DEFAULT '0' COMMENT 'Heroic',
  `hp_d2` int NOT NULL DEFAULT '0' COMMENT 'Mythic; negative = 25-man-locked (always x25)',
  `hp_d3` int NOT NULL DEFAULT '0' COMMENT 'Ascended; negative = 25-man-locked (always x25)',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (80642,1105520,1474027,2218539,3234783,'Magmadar\'s Right Head: mirrors the body\'s row (MC_PV video: heads always read the same figure as Magmadar, \"PV = Magmadar\") -- damage is redirected to the body in boss_magmadar_coa.cpp, this row only sizes the shared pool');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11982,1105520,1474027,2218539,3234783,'Magmadar: CoA video Ascended (74.4M/23); d0-d2 = own (=Golemagg\'s) prior shape anchored on the new d3; heads (80642/80643) below mirror this row unchanged');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11988,1104793,1473058,2217081,3232656,'Golemagg the Incinerator: no CoA/BB video of its own; own prior row x K=1.3645 (global CoA/current-design rescale)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12098,441316,588422,885626,1291304,'Sulfuron Harbinger: CoA video Ascended (29.7M/23); d0-d2 = own prior shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12056,884285,1179047,1774570,2586957,'Baron Geddon: CoA video Ascended (59.5M/23); d0-d2 = own prior shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (10184,842058,1122744,1689827,2463885,'Onyxia: Normal = Heroic x 0.750 (set), Heroic measured, Mythic = Heroic x 1.505 (pattern), Ascended = Heroic x 2.195 (pattern)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14509,248964,358508,468052,577596,'ZG High Priest Thekal: stock 719,550, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14507,497928,717016,936105,1155193,'ZG High Priest Venoxis: stock 1,439,100, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14517,497928,717016,936105,1155193,'ZG High Priestess Jeklik: stock 1,439,100, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14510,497928,717016,936105,1155193,'ZG High Priestess Mar\'li: stock 1,439,100, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14515,497928,717016,936105,1155193,'ZG High Priestess Arlokk: stock 1,439,100, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11380,497928,717016,936105,1155193,'ZG Jin\'do the Hexxer: stock 1,439,100, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11382,622364,896204,1170044,1443884,'ZG Bloodlord Mandokir: stock 1,798,740, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15114,622364,896204,1170044,1443884,'ZG Gahz\'ranka: stock 1,798,740, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15082,318182,458182,598182,738182,'ZG Gri\'lek: 3.5 million at 11 players in the tester\'s live video of 2026-11-04');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15083,108341,156011,203681,251351,'ZG Hazza\'rah: stock 266,500 -> Edge of Madness median 313,125, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15084,108341,156011,203681,251351,'ZG Renataki: stock 333,100 -> Edge of Madness median 313,125, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15085,108341,156011,203681,251351,'ZG Wushoolay: stock 293,150 -> Edge of Madness median 313,125, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14834,647307,932122,1216937,1501752,'ZG Hakkar: stock 1,870,830, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12435,521444,695259,1046425,1525760,'BWL Razorgore the Untamed: stock 1,507,064, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (13020,1997673,2663564,4008896,5845246,'BWL Vaelastrasz the Corrupt: stock 5,773,622, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12017,1281332,1708443,2571355,3749213,'BWL Broodlord Lashlayer: stock 3,703,273, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11983,422837,563783,848543,1237234,'BWL Firemaw: stock 1,629,432 -> BWL drakes median 1,222,074, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14601,422837,563783,848543,1237234,'BWL Ebonroc: stock 1,222,074 -> BWL drakes median 1,222,074, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11981,422837,563783,848543,1237234,'BWL Flamegor: stock 509,197 -> BWL drakes median 1,222,074, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14020,1042888,1390518,2092850,3051520,'BWL Chromaggus: stock 3,014,129, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11583,1558215,2077620,3126999,4559380,'BWL Nefarian: stock 4,503,512, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15348,374570,499427,751682,1096004,'AQ20 Kurinnaxx: stock 1,082,575, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15341,374570,499427,751682,1096004,'AQ20 General Rajaxx: stock 1,082,575, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15340,599358,799144,1202782,1753739,'AQ20 Moam: stock 1,732,250, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15370,599358,799144,1202782,1753739,'AQ20 Buru the Gorger: stock 1,732,250, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15369,374570,499427,751682,1096004,'AQ20 Ayamiss the Hunter: stock 1,082,575, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15339,973884,1298512,1954374,2849612,'AQ20 Ossirian the Unscarred: stock 2,814,695, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15263,779166,1038888,1563617,2279861,'AQ40 The Prophet Skeram: stock 2,251,925, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15511,325277,433703,652761,951770,'AQ40 Lord Kri: stock 940,108, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15544,149828,199771,300673,438401,'AQ40 Vem: stock 433,030, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15543,103727,138303,208158,303509,'AQ40 Princess Yauj: stock 299,790, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15516,779107,1038810,1563499,2279690,'AQ40 Battleguard Sartura: stock 2,251,756, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15510,681719,908958,1368062,1994728,'AQ40 Fankriss the Unyielding: stock 1,970,286, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15299,1558215,2077620,3126999,4559380,'AQ40 Viscidus: stock 4,503,512, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15509,779107,1038810,1563499,2279690,'AQ40 Princess Huhuran: stock 2,251,756, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15276,599358,799144,1202782,1753739,'AQ40 Emperor Vek\'lor: stock 1,732,250, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15275,973884,1298512,1954374,2849612,'AQ40 Emperor Vek\'nilash: stock 2,814,695, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15517,779107,1038810,1563499,2279690,'AQ40 Ouro: stock 2,251,756, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15589,461010,614680,925147,1348929,'AQ40 Eye of C\'Thun: stock 1,332,400, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15727,2025679,2700906,4065099,5927193,'AQ40 C\'Thun: stock 5,854,566, x6.92 at 20 players (built, not measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (10189,1175972,1936186,2478908,3412458,'Basalthane: all four difficulties measured/extrapolated and dynamic-flex (10-25 players)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12264,775397,1033863,1556054,2267615,'Shazzrah: no CoA video; BB video Ascended (15.092M/22) x C=3.306, d0-d2 = own prior shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12057,1105520,1474027,2218539,3234783,'Garr: CoA video Ascended (74.4M/23); d0-d2 = own prior shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12259,884118,1178824,1774235,2586957,'Gehennas: CoA video Ascended (59.5M/23); d0-d2 = own prior shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12118,588759,785012,1181513,1722727,'Lucifron: CoA video Ascended (37.9M/22 players); d0-d2 = own prior hp_d0:d1:d2 shape anchored on the new d3');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (80643,1105520,1474027,2218539,3234783,'Magmadar\'s Left Head: mirrors the body\'s row, same reasoning as the right head');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12018,890963,1187950,1787968,2606980,'Majordomo Executus: no CoA/BB video of its own; own prior row x K=1.3645 (global CoA/current-design rescale)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11502,2394118,3192157,4747960,7058824,'Ragnaros: CoA video Normal (20.3M/17, 50% of his 40.7M total) and Ascended (60M/17, 50% of his 120M total) are both direct readings; d1/d2 = own prior d1/d0, d2/d0 ratios anchored on the new d0 (his own Heroic-Mythic-Ascended pattern differs from the boss');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12268,200444,288639,376834,465029,'Shadow of Lucifron: BB video Mythic (2.85M/25) -> d0 via /1.88, x C=3.306, then the trash ratio 1:1.44:1.88:2.32; replaces rev_20260930_92\'s 25%-of-Lucifron placeholder with a measured figure');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11662,121814,175412,229010,282609,'Corvus the Nimble (Flamewaker Priest): CoA video Ascended (6.5M/23); d0-d2 via the trash ratio 1:1.44:1.88:2.32 (never flexed before, no prior shape of its own)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12143,53245,76673,100101,123529,'Lesser Son of Flame: CoA video Ascended (2.1M/17); d0-d2 via the trash ratio 1:1.44:1.88:2.32; newly flexed (previously static HealthModifier only)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11673,87174,125530,163886,202243,'Ancient Core Hound: BB video Mythic (942K/19) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11671,20359,29317,38275,47233,'Core Hound: BB video Mythic (220K/19) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11668,33777,48640,63502,78364,'Firelord (trash): BB video Mythic (365K/19) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11666,16784,24168,31553,38938,'Firewalker: BB video Mythic (210K/22) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11669,3887,5597,7307,9017,'Flame Imp: BB video Mythic (42K/19) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11667,16784,24168,31553,38938,'Flameguard: BB video Mythic (210K/22), same reading as Firewalker -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11665,42384,61033,79681,98330,'Lava Annihilator: BB video Mythic (458K/19) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12076,20780,29923,39066,48209,'Lava Elemental: BB video Mythic (260K/22) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12100,16784,24168,31553,38938,'Lava Reaver: BB video Mythic (210K/22), same reading as Firewalker -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (12101,42384,61033,79681,98330,'Lava Surger: BB video Mythic (458K/19), same reading as Lava Annihilator -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11659,133964,192908,251852,310796,'Molten Destroyer: BB video Mythic (1.6M/21) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11658,133964,192908,251852,310796,'Molten Giant: BB video Mythic (1.6M/21), same reading as Molten Destroyer -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11664,176267,253825,331383,408940,'Flamewaker Elite: BB video Mythic (2.406M/24) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11663,176267,253825,331383,408940,'Flamewaker Acolyte (Healer): BB video Mythic (2.406M/24), same reading as Flamewaker Elite -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11672,65056,93681,122306,150931,'Cindermaw (Core Rager): BB video Mythic (740K/20) -> d0 via /1.88, x C=3.306, then 1:1.44:1.88:2.32');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92026,63388,91278,119168,147059,'Son of Flame: CoA video Ascended (2.5M/17p); trash ratio for d0-d2');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92027,98884,142394,185903,229412,'Greater Son of Flame: CoA video Ascended (3.9M/17p); trash ratio for d0-d2');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92028,1294725,1864405,2434084,3003763,'[low confidence] no reading; log bound 2200559@15p x1.365');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92031,121814,175412,229010,282609,'Cull the Destroyer: CoA video Ascended (6.5M/23), same reading as Corvus; every difficulty');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92032,121814,175412,229010,282609,'Proxima the Opressor: CoA video Ascended (6.5M/23), same reading as Corvus; every difficulty');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92033,121814,175412,229010,282609,'Ebon the Cruel: CoA video Ascended (6.5M/23), same reading as Corvus; every difficulty');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92030,8625,11501,19553,32147,'Sacrificial Chains: Normal = Heroic x 0.750 (set), Heroic/Mythic/Ascended measured (mc-dataset.json kill health / player count)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11661,88412,117882,177424,258696,'Flamewaker: 10% of Gehennas\' own hp_dN (rev_20260930_94), Bronzebeard-realm reading per the user');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15041,3304,4758,8431,10680,'ZG Spawn of Mar\'li: live 36,342 at 11 players (measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14884,979,1410,1841,2271,'ZG Parasitic Serpent: live 10,768 at 11 players (measured)');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (92005,19959,28741,37523,46305,'ZG Heart of Hakkar: Normal measured, then the ladder');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (15101,3304,4758,6212,7665,'ZG Zulian Prowler (Arlokk): live 36,342 at 11 players (measured), ZG ladder');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (11368,1430,2059,3100,6300,'ZG Bloodseeker Bat: Normal, Mythic and Ascended measured');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14965,0,0,33403,69252,'ZG Frenzied Bloodseeker Bat: Mythic and Ascended measured');
INSERT IGNORE INTO `coa_boss_flex` (`entry`, `hp_d0`, `hp_d1`, `hp_d2`, `hp_d3`, `comment`) VALUES (14915,1514,2663,3812,4961,'ZG Spider Egg: Normal/Mythic live egg kills 2026-08-02/04; Heroic/Ascended estimated');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `coa_boss_schedule` (
  `entry` int unsigned NOT NULL COMMENT 'base creature entry, all four difficulties',
  `idx` int unsigned NOT NULL,
  `spell_d0` int unsigned NOT NULL DEFAULT '0',
  `spell_d1` int unsigned NOT NULL DEFAULT '0',
  `spell_d2` int unsigned NOT NULL DEFAULT '0',
  `spell_d3` int unsigned NOT NULL DEFAULT '0',
  `effect_d0` int unsigned NOT NULL DEFAULT '0' COMMENT 'cast when the dummy completes, 0 none',
  `effect_d1` int unsigned NOT NULL DEFAULT '0' COMMENT 'cast when the dummy completes, 0 none',
  `effect_d2` int unsigned NOT NULL DEFAULT '0' COMMENT 'cast when the dummy completes, 0 none',
  `effect_d3` int unsigned NOT NULL DEFAULT '0' COMMENT 'cast when the dummy completes, 0 none',
  `first_ms` int unsigned NOT NULL DEFAULT '0',
  `first_max_ms` int unsigned NOT NULL DEFAULT '0' COMMENT 'above first_ms: first cast drawn from [first_ms, first_max_ms]',
  `period_ms` int unsigned NOT NULL DEFAULT '0' COMMENT '0 casts once',
  `period_max_ms` int unsigned NOT NULL DEFAULT '0' COMMENT 'above period_ms: each repeat drawn from [period_ms, period_max_ms]',
  `hp_pct` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '>0 casts once below this health instead of on a clock',
  `target` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '0 tank, 1 random non-tank, 2 self, 3 area',
  `comment` varchar(128) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`,`idx`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12118,0,2105212,2105212,2105212,2105212,2105213,2105213,2105213,2105213,5300,0,15100,0,0,3,'Shadow Bolt');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12118,1,975011,975011,975011,975011,0,0,0,0,6000,10000,6000,10000,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12118,2,2105206,2105206,2105206,2105206,2105207,2105207,2105207,2105207,18800,0,79900,0,0,3,'Curse of Lucifron');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12118,3,2105218,2105218,2105218,2105218,2105219,2105219,2105219,2105219,29200,0,25100,0,0,3,'Suppressing Shadows [designed: landing spell]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,0,975011,975011,975011,975011,0,0,0,0,6000,10000,6800,10400,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,1,2105407,2105407,2105407,2105407,0,0,0,0,8500,0,30000,0,0,3,'Rain of Fire');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,2,2105405,2105405,2105405,2105405,2105406,2105406,2105406,2105406,9500,0,15100,0,0,3,'Incinerate');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,3,2105415,2105415,2105415,2105415,2105416,2105416,2105416,2105416,11100,0,39900,0,0,3,'Curse of Gehennas');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,4,2105429,2105429,2105429,2105429,2105430,2105430,2105430,2105430,15400,0,20000,0,0,1,'Immolate');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12259,5,2105417,2105417,2105417,2105417,0,0,0,0,50700,0,78100,0,0,4,'Conjure Flame Orb');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12057,0,975011,975011,975011,975011,0,0,0,0,12000,0,8200,0,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,0,2105601,2105601,2105601,2105601,0,0,0,0,3600,0,8400,0,0,0,'Arcane Explosion');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,1,975011,975011,975011,975011,0,0,0,0,6000,10000,7600,12800,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,5,2105609,2105609,2105609,2105609,2105610,2105610,2105610,2105610,23600,0,34800,0,0,3,'Mass Counterspell');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,3,2105611,2105611,2105611,2105611,0,0,0,0,14600,0,16400,0,0,3,'Blink');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,4,2105605,2105605,2105605,2105605,2105606,2105606,2105606,2105606,18400,0,65200,0,0,3,'Arcane Instability');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,2,2105607,2105607,2105607,2105607,2105608,2105608,2105608,2105608,14100,0,30200,0,0,0,'Dampen Magic');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12264,6,2105612,2105612,2105612,2105612,2105613,2105614,2105615,2105616,44300,0,64599,0,0,3,'Arcane Force Nova');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,0,2105749,2105749,2105749,2105749,0,0,0,0,1500,0,3000,0,0,0,'Fire Strike');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,1,2105750,2105750,2105750,2105750,0,0,0,0,2300,0,7300,0,0,0,'Fierce Fire Strike');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,2,2105717,2105717,2105717,2105717,2105718,2105718,2105718,2105718,9100,0,39900,0,0,3,'Ignite Powers');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,3,2105751,2105751,2105751,2105751,2105752,2105752,2105752,2105752,11100,0,24600,0,0,0,'Engulf in Flames');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,4,2105701,2105701,2105701,2105701,2105702,2105702,2105702,2105702,14200,0,49000,0,0,1,'Living Bomb');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,5,2105756,2105756,2105756,2105756,0,0,0,0,15300,0,27600,0,0,0,'Melt Through');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,6,2105740,2105740,2105740,2105740,0,0,0,0,29100,0,60100,0,0,0,'Inferno');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12056,7,2105747,2105747,2105747,2105747,2105748,2105748,2105748,2105748,0,0,0,0,4,3,'Armageddon [below 4%]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,0,19781,19781,19781,19781,0,0,0,0,1400,0,12700,0,0,0,'Flame Spear');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,1,19780,19780,19780,19780,0,0,0,0,4500,0,13000,0,0,0,'Hand of Ragnaros');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,2,19777,19777,19777,19777,0,0,0,0,6600,0,8200,0,0,0,'Dark Strike');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,3,19779,19779,19779,19779,0,0,0,0,11500,0,22800,0,0,0,'Inspire');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,4,19778,19778,19778,19778,0,0,0,0,11900,0,15100,0,0,0,'Demoralizing Shout');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,5,975011,975011,975011,975011,0,0,0,0,6000,10000,6000,10000,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12098,6,2105905,2105905,2105905,2105905,2105906,2105906,2105906,2105906,0,0,0,0,50,1,'Conflagrate [below 50%]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,0,975011,975011,975011,975011,0,0,0,0,6900,14600,6000,10000,0,0,'Fierce Blow');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,1,2105812,2105812,2105812,2105812,2105814,2105814,2105814,2105814,6900,0,12100,0,0,3,'Lava Burst');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,2,2105817,2105817,2105817,2105817,0,0,0,0,9000,0,45100,0,0,0,'Massive Stomp');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (12118,4,2105201,2105201,2105201,2105201,2105205,2105205,2105205,2105205,20900,27500,22200,22600,0,3,'Impending Doom [logs: first 20.9-27.5 s, repeat 22.2-22.6 s]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,3,2105802,2105802,2105802,2105802,0,0,0,0,10000,0,18000,0,0,0,'Magma Splash [designed]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,4,2105806,2105806,2105806,2105806,0,0,0,0,16000,0,32000,0,0,0,'Molten Armor [designed]');
INSERT IGNORE INTO `coa_boss_schedule` (`entry`, `idx`, `spell_d0`, `spell_d1`, `spell_d2`, `spell_d3`, `effect_d0`, `effect_d1`, `effect_d2`, `effect_d3`, `first_ms`, `first_max_ms`, `period_ms`, `period_max_ms`, `hp_pct`, `target`, `comment`) VALUES (11988,5,2105825,2105825,2105825,2105825,0,0,0,0,13000,0,45100,0,0,3,'Cave In, 4 s after Massive Stomp [corpus]');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `coa_world_boss` (
  `entry` int unsigned NOT NULL,
  `health` int unsigned NOT NULL DEFAULT '0' COMMENT 'fixed pool, used when per_player is 0',
  `per_player` int unsigned NOT NULL DEFAULT '0' COMMENT '> 0: health per player around him on pull',
  `radius` float NOT NULL DEFAULT '100',
  `min_players` int unsigned NOT NULL DEFAULT '10',
  `max_players` int unsigned NOT NULL DEFAULT '40',
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`entry`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (6109,38760524,0,100,10,40,'Azuregos: Ascension kill, 24 players');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (12397,38775140,0,100,10,40,'Lord Kazzak: Ascension kill, 23 players');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (14887,21827020,0,100,10,40,'Ysondre: Azuregos x 1802/3200 (built)');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (14888,21827020,0,100,10,40,'Lethon: Azuregos x 1802/3200 (built)');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (14889,21827020,0,100,10,40,'Emeriss: Azuregos x 1802/3200 (built)');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (14890,21827020,0,100,10,40,'Taerar: Azuregos x 1802/3200 (built)');
INSERT IGNORE INTO `coa_world_boss` (`entry`, `health`, `per_player`, `radius`, `min_players`, `max_players`, `comment`) VALUES (64601,38760524,1615022,1000,10,40,'Azuregos (map 881): per player, the Ascension kill of 24 players');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `coa_spell_fix` (
  `spell_id` int unsigned NOT NULL,
  `effect_index` tinyint unsigned NOT NULL,
  `value` int NOT NULL,
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`effect_index`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

INSERT IGNORE INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES (2110405,0,3051,'Fireball Storm, Ascended hit: DBC 2275, below Mythic 2594');
INSERT IGNORE INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES (2110405,1,407,'Fireball Storm, Ascended burn: DBC 260, below Mythic 346');
INSERT IGNORE INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES (2110410,0,814,'War Stomp, Ascended: DBC 3500, five times Mythic 692');
INSERT IGNORE INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES (2110816,0,434,'Scorched (drakes), Ascended: DBC 381, barely above Mythic 369');
INSERT IGNORE INTO `coa_spell_fix` (`spell_id`, `effect_index`, `value`, `comment`) VALUES (2110823,0,455,'Flame Buffet, Normal: DBC 341, far below the step to Heroic 618');
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `charsections_dbc` (
  `Id` int NOT NULL DEFAULT '0',
  `Race` int NOT NULL DEFAULT '0',
  `Gender` int NOT NULL DEFAULT '0',
  `GenType` int NOT NULL DEFAULT '0',
  `TexturePath1` varchar(100) DEFAULT NULL,
  `TexturePath2` varchar(100) DEFAULT NULL,
  `TexturePath3` varchar(100) DEFAULT NULL,
  `Flags` int NOT NULL DEFAULT '0',
  `Type` int NOT NULL DEFAULT '0',
  `Color` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE IF NOT EXISTS `emotetextsound_dbc` (
  `Id` int NOT NULL DEFAULT '0',
  `EmotesTextId` int NOT NULL DEFAULT '0',
  `RaceId` int NOT NULL DEFAULT '0',
  `SexId` int NOT NULL DEFAULT '0',
  `SoundId` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


-- End By leewheel
