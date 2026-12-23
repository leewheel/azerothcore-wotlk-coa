-- By leewheel 20261223
-- worldserver MCP：多机器人话题讨论排班
--   1) playerbots_coa_chat_topics：话题、参与机器人、轮次与最近发言记录
--   2) playerbots_coa_chat_takeover 补列：topic_id / turn_index / topic_text / recent_lines / due_at
-- 约定：每条 agent 台词硬上限 30 字；机器人之间按 4~9 秒错峰，不刷屏。
-- 幂等：建表 IF NOT EXISTS，补列按 information_schema 判断，可重复执行。
-- End By leewheel

CREATE TABLE IF NOT EXISTS `playerbots_coa_chat_topics` (
  `id` BIGINT UNSIGNED NOT NULL,
  `topic` VARCHAR(255) NOT NULL COMMENT '讨论的事情或游戏事物',
  `channel` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'CoaLive 频道枚举',
  `bot_guids` VARCHAR(500) NOT NULL DEFAULT '' COMMENT '参与机器人 bot_guid，逗号分隔',
  `max_turns` INT UNSIGNED NOT NULL DEFAULT 1 COMMENT '总轮数（每轮所有参与机器人各说一次）',
  `turn` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '已完成的轮数',
  `cursor` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '下一个发言的机器人下标',
  `recent_lines` VARCHAR(1000) NOT NULL DEFAULT '' COMMENT '最近几条发言，供后续机器人接话',
  `state` ENUM('running','done','expired') NOT NULL DEFAULT 'running',
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `state` (`state`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='多机器人话题讨论（By leewheel 20261223）';

SET @leewheel_col := (SELECT COUNT(*) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'playerbots_coa_chat_takeover' AND column_name = 'topic_id');
SET @leewheel_sql := IF(@leewheel_col = 0,
  'ALTER TABLE `playerbots_coa_chat_takeover` ADD COLUMN `topic_id` BIGINT UNSIGNED NOT NULL DEFAULT 0', 'DO 0');
PREPARE leewheel_stmt FROM @leewheel_sql;
EXECUTE leewheel_stmt;
DEALLOCATE PREPARE leewheel_stmt;

SET @leewheel_col := (SELECT COUNT(*) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'playerbots_coa_chat_takeover' AND column_name = 'turn_index');
SET @leewheel_sql := IF(@leewheel_col = 0,
  'ALTER TABLE `playerbots_coa_chat_takeover` ADD COLUMN `turn_index` INT UNSIGNED NOT NULL DEFAULT 0', 'DO 0');
PREPARE leewheel_stmt FROM @leewheel_sql;
EXECUTE leewheel_stmt;
DEALLOCATE PREPARE leewheel_stmt;

SET @leewheel_col := (SELECT COUNT(*) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'playerbots_coa_chat_takeover' AND column_name = 'topic_text');
SET @leewheel_sql := IF(@leewheel_col = 0,
  'ALTER TABLE `playerbots_coa_chat_takeover` ADD COLUMN `topic_text` VARCHAR(255) NOT NULL DEFAULT ''''', 'DO 0');
PREPARE leewheel_stmt FROM @leewheel_sql;
EXECUTE leewheel_stmt;
DEALLOCATE PREPARE leewheel_stmt;

SET @leewheel_col := (SELECT COUNT(*) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'playerbots_coa_chat_takeover' AND column_name = 'recent_lines');
SET @leewheel_sql := IF(@leewheel_col = 0,
  'ALTER TABLE `playerbots_coa_chat_takeover` ADD COLUMN `recent_lines` VARCHAR(1000) NOT NULL DEFAULT ''''', 'DO 0');
PREPARE leewheel_stmt FROM @leewheel_sql;
EXECUTE leewheel_stmt;
DEALLOCATE PREPARE leewheel_stmt;

SET @leewheel_col := (SELECT COUNT(*) FROM information_schema.columns
  WHERE table_schema = DATABASE() AND table_name = 'playerbots_coa_chat_takeover' AND column_name = 'due_at');
SET @leewheel_sql := IF(@leewheel_col = 0,
  'ALTER TABLE `playerbots_coa_chat_takeover` ADD COLUMN `due_at` INT UNSIGNED NOT NULL DEFAULT 0', 'DO 0');
PREPARE leewheel_stmt FROM @leewheel_sql;
EXECUTE leewheel_stmt;
DEALLOCATE PREPARE leewheel_stmt;
