-- By leewheel 20261215
-- 修复：12-04 基础脚本误给 playerbots_dungeon_suggestion_definition.slug 加了单列唯一键，
-- 普通与英雄难度共用同一个 slug，导致 INSERT IGNORE 把 32 条难度定义全部吞掉（3396 只有 56/88 行）。
-- 本 SQL：删掉错误的单列唯一键 slug → 按 (slug, expansion, difficulty) 去重并建联合唯一键 → INSERT IGNORE 补齐全部 88 条。
-- 幂等：索引按 information_schema 判断后增删，数据用 INSERT IGNORE（联合唯一键兜底），可重复执行。
-- End By leewheel

-- 1) 旧库若仍有单列唯一键 `slug`，先删除（联合唯一键名不同，不会误删）
SET @leewheel_slug_old := (SELECT COUNT(*) FROM information_schema.statistics WHERE table_schema = DATABASE() AND table_name = 'playerbots_dungeon_suggestion_definition' AND index_name = 'slug');
SET @leewheel_sql_drop := IF(@leewheel_slug_old > 0, 'ALTER TABLE `playerbots_dungeon_suggestion_definition` DROP INDEX `slug`', 'DO 0');
PREPARE leewheel_stmt_drop FROM @leewheel_sql_drop;
EXECUTE leewheel_stmt_drop;
DEALLOCATE PREPARE leewheel_stmt_drop;

-- 2) 按联合键去重（同一副本同一难度只保留 id 最小的一行；本表为基础定义表，不存玩家进度）
DELETE t2 FROM `playerbots_dungeon_suggestion_definition` t2
  INNER JOIN `playerbots_dungeon_suggestion_definition` t1
  ON t1.`slug` = t2.`slug` AND t1.`expansion` = t2.`expansion` AND t1.`difficulty` = t2.`difficulty` AND t1.`id` < t2.`id`;

-- 3) 建联合唯一键 (slug, expansion, difficulty)
SET @leewheel_uniq := (SELECT COUNT(*) FROM information_schema.statistics WHERE table_schema = DATABASE() AND table_name = 'playerbots_dungeon_suggestion_definition' AND index_name = 'uniq_slug_exp_diff');
SET @leewheel_sql_add := IF(@leewheel_uniq = 0, 'ALTER TABLE `playerbots_dungeon_suggestion_definition` ADD UNIQUE KEY `uniq_slug_exp_diff` (`slug`, `expansion`, `difficulty`)', 'DO 0');
PREPARE leewheel_stmt_add FROM @leewheel_sql_add;
EXECUTE leewheel_stmt_add;
DEALLOCATE PREPARE leewheel_stmt_add;

-- 4) 补齐全部 88 条副本建议定义（已有的由联合唯一键忽略）
INSERT IGNORE INTO `playerbots_dungeon_suggestion_definition` (`slug`, `name`, `expansion`, `difficulty`, `min_level`, `max_level`, `comment`) VALUES
('rfc','Ragefire Chasm',0,0,15,21,NULL),
('dm','Deadmines',0,0,15,23,NULL),
('wc','Wailing Caverns',0,0,17,27,NULL),
('sfk','Shadowfang Keep',0,0,18,24,NULL),
('bfd','Blackfathom Deeps',0,0,20,27,NULL),
('stocks','Stormwind Stockade',0,0,22,30,NULL),
('gnomer','Gnomeregan',0,0,26,36,NULL),
('sm-gy','Scarlet Monastery: Graveyard',0,0,26,36,NULL),
('sm-lib','Scarlet Monastery: Library',0,0,29,39,NULL),
('rfk','Razorfen Kraul',0,0,32,35,NULL),
('sm-armory','Scarlet Monastery: Armory',0,0,32,42,NULL),
('sm-cath','Scarlet Monastery: Cathedral',0,0,35,45,NULL),
('rfd','Razorfen Downs',0,0,42,45,NULL),
('ulda','Uldaman',0,0,42,52,NULL),
('mara','Maraudon',0,0,42,52,NULL),
('zf','Zul\'Farrak',0,0,46,56,NULL),
('st','Temple of Atal\'Hakkar',0,0,50,60,NULL),
('brd','Blackrock Depths',0,0,52,60,NULL),
('dm-w','Dire Maul: West',0,0,55,60,NULL),
('dm-e','Dire Maul: East',0,0,55,60,NULL),
('dm-n','Dire Maul: North',0,0,55,60,NULL),
('lbrs','Lower Blackrock Spire',0,0,55,60,NULL),
('scholo','Scholomance',0,0,58,60,NULL),
('strat','Stratholme',0,0,58,60,NULL),
('hfr','Hellfire Ramparts',1,0,59,67,NULL),
('bf','The Blood Furnace',1,0,60,68,NULL),
('sp','The Slave Pens',1,0,61,69,NULL),
('ub','The Underbog',1,0,62,70,NULL),
('mt','Mana-Tombs',1,0,63,70,NULL),
('ac','Auchenai Crypts',1,0,64,70,NULL),
('seth','Sethekk Halls',1,0,66,70,NULL),
('oh','Old Hillsbrad Foothills',1,0,66,70,NULL),
('bm','The Black Morass',1,0,68,70,NULL),
('mech','The Mechanar',1,0,68,70,NULL),
('bot','The Botanica',1,0,69,70,NULL),
('arc','The Arcatraz',1,0,69,70,NULL),
('sh','The Shattered Halls',1,0,69,70,NULL),
('sv','The Steamvault',1,0,69,70,NULL),
('sl','Shadow Labyrinth',1,0,69,70,NULL),
('mgt','Magister\'s Terrace',1,0,70,73,NULL),
('hfr','Hellfire Ramparts',1,1,70,73,NULL),
('bf','The Blood Furnace',1,1,70,73,NULL),
('sp','The Slave Pens',1,1,70,73,NULL),
('ub','The Underbog',1,1,70,73,NULL),
('mt','Mana-Tombs',1,1,70,73,NULL),
('ac','Auchenai Crypts',1,1,70,73,NULL),
('seth','Sethekk Halls',1,1,70,73,NULL),
('oh','Old Hillsbrad Foothills',1,1,70,73,NULL),
('bm','The Black Morass',1,1,70,73,NULL),
('mech','The Mechanar',1,1,70,73,NULL),
('bot','The Botanica',1,1,70,73,NULL),
('arc','The Arcatraz',1,1,70,73,NULL),
('sh','The Shattered Halls',1,1,70,73,NULL),
('sv','The Steamvault',1,1,70,73,NULL),
('sl','Shadow Labyrinth',1,1,70,73,NULL),
('mgt','Magister\'s Terrace',1,1,70,73,NULL),
('uk','Utgarde Keep',2,0,70,72,NULL),
('nexus','The Nexus',2,0,71,73,NULL),
('an','Azjol-Nerub',2,0,72,74,NULL),
('ak','Ahn\'kahet: The Old Kingdom',2,0,73,75,NULL),
('dtk','Drak\'Tharon Keep',2,0,74,76,NULL),
('vh','Violet Hold',2,0,75,77,NULL),
('gd','Gundrak',2,0,76,78,NULL),
('hos','Halls of Stone',2,0,77,79,NULL),
('hol','Halls of Lightning',2,0,80,80,NULL),
('cos','The Culling of Stratholme',2,0,80,80,NULL),
('oculus','The Oculus',2,0,80,80,NULL),
('up','Utgarde Pinnacle',2,0,80,80,NULL),
('toc','Trial of the Champion',2,0,80,80,NULL),
('fos','Forge of Souls',2,0,80,80,NULL),
('pos','Pit of Saron',2,0,80,80,NULL),
('hor','Halls of Reflection',2,0,80,80,NULL),
('uk','Utgarde Keep',2,1,80,80,NULL),
('nexus','The Nexus',2,1,80,80,NULL),
('an','Azjol-Nerub',2,1,80,80,NULL),
('ak','Ahn\'kahet: The Old Kingdom',2,1,80,80,NULL),
('dtk','Drak\'Tharon Keep',2,1,80,80,NULL),
('vh','Violet Hold',2,1,80,80,NULL),
('gd','Gundrak',2,1,80,80,NULL),
('hos','Halls of Stone',2,1,80,80,NULL),
('hol','Halls of Lightning',2,1,80,80,NULL),
('cos','The Culling of Stratholme',2,1,80,80,NULL),
('oculus','The Oculus',2,1,80,80,NULL),
('up','Utgarde Pinnacle',2,1,80,80,NULL),
('toc','Trial of the Champion',2,1,80,80,NULL),
('fos','Forge of Souls',2,1,80,80,NULL),
('pos','Pit of Saron',2,1,80,80,NULL),
('hor','Halls of Reflection',2,1,80,80,NULL);
