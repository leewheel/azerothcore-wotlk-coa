-- By leewheel 20261226
-- Worldserver MCP 小助手：玩家反馈工单、多 Agent 注册与密钥哈希、事件时间线、上线通知与工具调用审计
-- 幂等可重复执行；落在各国度 Characters 库，由内置数据库更新器在启动时应用。

CREATE TABLE IF NOT EXISTS `world_mcp_feedback` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '工单编号（玩家看到 #id）',
  `uuid` CHAR(36) NOT NULL COMMENT '全局唯一标识',
  `realm_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `realm_name` VARCHAR(64) NOT NULL DEFAULT '',
  `instance_uuid` VARCHAR(64) NOT NULL DEFAULT '' COMMENT 'worldserver 进程实例标识',
  `char_guid` INT UNSIGNED NOT NULL COMMENT 'characters.guid',
  `player_name` VARCHAR(64) NOT NULL DEFAULT '',
  `account_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `source` VARCHAR(32) NOT NULL DEFAULT 'command' COMMENT 'command / admin_manual / admin_manual_offline',
  `category` VARCHAR(32) NOT NULL DEFAULT 'other' COMMENT 'quest_stuck/quest_item_drop/object_placement/object_loot/item_bug/other',
  `raw_text` VARCHAR(300) NOT NULL DEFAULT '',
  `clean_text` VARCHAR(300) NOT NULL DEFAULT '',
  `context_json` MEDIUMTEXT NOT NULL COMMENT '完整现场上下文 JSON（utf8mb4）',
  `context_hash` CHAR(40) NOT NULL DEFAULT '' COMMENT '正文与目标的归一化 SHA-256 前40位',
  `fingerprint` CHAR(40) NOT NULL DEFAULT '' COMMENT '类别与目标、地图粗网格指纹，用于跨玩家聚合',
  `canonical_id` BIGINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '非0表示被聚合到该主工单',
  `occurrence_count` INT UNSIGNED NOT NULL DEFAULT 1,
  `linked_report_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `state` VARCHAR(32) NOT NULL DEFAULT 'pending',
  `fix_timing` VARCHAR(32) NOT NULL DEFAULT '' COMMENT 'live_safe / after_player_logout / maintenance_window',
  `waiting_player_guids` VARCHAR(512) NOT NULL DEFAULT '',
  `ready_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `lease_owner` VARCHAR(64) NOT NULL DEFAULT '',
  `lease_expires_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `claim_attempts` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `fix_summary` VARCHAR(500) NOT NULL DEFAULT '',
  `internal_note` TEXT NULL,
  `artifact_json` MEDIUMTEXT NULL,
  `verify_json` MEDIUMTEXT NULL,
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `updated_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `resolved_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_uuid` (`uuid`),
  KEY `idx_state_lease_created` (`state`, `lease_expires_at`, `created_at`),
  KEY `idx_char_created` (`char_guid`, `created_at`),
  KEY `idx_fingerprint_state` (`fingerprint`, `state`),
  KEY `idx_cursor` (`state`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='小助手玩家反馈与修复工单';

CREATE TABLE IF NOT EXISTS `world_mcp_agent` (
  `agent_id` VARCHAR(64) NOT NULL,
  `name` VARCHAR(64) NOT NULL DEFAULT '',
  `client_info` VARCHAR(255) NOT NULL DEFAULT '',
  `scopes` VARCHAR(255) NOT NULL DEFAULT '',
  `webhook_url` VARCHAR(255) NOT NULL DEFAULT '',
  `status` VARCHAR(16) NOT NULL DEFAULT 'online',
  `last_seen_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `active_leases` INT UNSIGNED NOT NULL DEFAULT 0,
  `resolved_total` INT UNSIGNED NOT NULL DEFAULT 0,
  `disabled_webhook` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `meta_json` MEDIUMTEXT NULL,
  PRIMARY KEY (`agent_id`),
  KEY `idx_status_seen` (`status`, `last_seen_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='MCP Agent 在线注册与心跳表';

CREATE TABLE IF NOT EXISTS `world_mcp_agent_key` (
  `key_hash` CHAR(64) NOT NULL COMMENT 'API Key 的 SHA-256 hex，不存明文',
  `agent_id` VARCHAR(64) NOT NULL,
  `label` VARCHAR(64) NOT NULL DEFAULT '',
  `scopes` VARCHAR(255) NOT NULL DEFAULT '',
  `enabled` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `rate_per_min` INT UNSIGNED NOT NULL DEFAULT 120,
  `webhook_secret` VARCHAR(128) NOT NULL DEFAULT '',
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `last_used_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`key_hash`),
  KEY `idx_agent_enabled` (`agent_id`, `enabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='MCP 多 Agent 访问密钥哈希表';

CREATE TABLE IF NOT EXISTS `world_mcp_event` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` BIGINT UNSIGNED NOT NULL,
  `actor` VARCHAR(80) NOT NULL DEFAULT '',
  `event_type` VARCHAR(40) NOT NULL DEFAULT '',
  `public_detail` VARCHAR(500) NOT NULL DEFAULT '',
  `internal_detail` VARCHAR(1000) NOT NULL DEFAULT '',
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_ticket_created` (`ticket_id`, `id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='工单状态流转与处理时间线';

CREATE TABLE IF NOT EXISTS `world_mcp_pending_notice` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `char_guid` INT UNSIGNED NOT NULL,
  `ticket_id` BIGINT UNSIGNED NOT NULL DEFAULT 0,
  `text` VARCHAR(255) NOT NULL,
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `sent_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_char_unsent` (`char_guid`, `sent_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='玩家离线时的修复结果上线通知队列';

CREATE TABLE IF NOT EXISTS `world_mcp_audit_log` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `agent_id` VARCHAR(64) NOT NULL DEFAULT '',
  `tool_name` VARCHAR(64) NOT NULL DEFAULT '',
  `ticket_id` BIGINT UNSIGNED NOT NULL DEFAULT 0,
  `ok` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `duration_ms` INT UNSIGNED NOT NULL DEFAULT 0,
  `summary` VARCHAR(500) NOT NULL DEFAULT '',
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_created` (`created_at`),
  KEY `idx_ticket` (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='MCP 工具调用审计日志';

-- By leewheel 20261226 兼容已建表实例的列宽收敛（MySQL MODIFY COLUMN 幂等可重复执行，防止重复应用旧结构仍报 1406）
ALTER TABLE `world_mcp_feedback` MODIFY COLUMN `source` VARCHAR(32) NOT NULL DEFAULT 'command' COMMENT 'command / admin_manual / admin_manual_offline';
ALTER TABLE `world_mcp_event` MODIFY COLUMN `actor` VARCHAR(80) NOT NULL DEFAULT '';
-- End By leewheel
