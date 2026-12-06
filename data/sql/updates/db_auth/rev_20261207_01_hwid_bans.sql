-- By leewheel 20261207 上游硬件码封禁：记录账号见过的硬件码、封禁名单、以及该账号最近一次登录上报的集合
-- 从 pending_db_auth 归档到这里，避免被数据库更新器自动重复执行；语句本身保持幂等。
CREATE TABLE IF NOT EXISTS `account_hwid` (
  `account_id` INT UNSIGNED NOT NULL,
  `kind`       TINYINT UNSIGNED NOT NULL,
  `hash`       BINARY(32) NOT NULL,
  `first_seen` INT UNSIGNED NOT NULL,
  `last_seen`  INT UNSIGNED NOT NULL,
  PRIMARY KEY (`account_id`, `kind`, `hash`),
  KEY `idx_hash` (`hash`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='每个账号见过的硬件码';

CREATE TABLE IF NOT EXISTS `hwid_banned` (
  `kind`       TINYINT UNSIGNED NOT NULL,
  `hash`       BINARY(32) NOT NULL,
  `account_id` INT UNSIGNED NOT NULL COMMENT '发起封禁的账号',
  `bandate`    INT UNSIGNED NOT NULL,
  `unbandate`  INT UNSIGNED NOT NULL COMMENT '与 bandate 相同表示永久封禁，与 account_banned 一致',
  `bannedby`   VARCHAR(50) NOT NULL,
  `banreason`  VARCHAR(255) NOT NULL,
  `active`     TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`kind`, `hash`, `account_id`, `bandate`),
  KEY `idx_hash` (`hash`),
  KEY `idx_account` (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='已封禁的硬件码';

CREATE TABLE IF NOT EXISTS `account_hwid_session` (
  `account_id` INT UNSIGNED NOT NULL,
  `login_time` INT UNSIGNED NOT NULL,
  `hashes`     VARBINARY(264) NOT NULL COMMENT '数量 x {类型, 32 字节哈希}；空表示客户端没上报',
  PRIMARY KEY (`account_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='最近一次认证服务器登录时上报的硬件码';

-- 硬件码封禁/解封权限，挂在封 IP / 解封 IP 同一组（角色 198）下
DELETE FROM `rbac_permissions` WHERE `id` IN (1012, 1013);
INSERT INTO `rbac_permissions` (`id`, `name`) VALUES
(1012, 'Command: ban hwid'),
(1013, 'Command: unban hwid');

DELETE FROM `rbac_linked_permissions` WHERE `id` = 198 AND `linkedId` IN (1012, 1013);
INSERT INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(198, 1012),
(198, 1013);
-- End By leewheel
