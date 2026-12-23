-- By leewheel 20261223
-- worldserver MCP：机器人聊天接管与个性配置
--   1) playerbots_coa_chat_persona_templates：上线机器人的默认个性模板（按 soul 原型挑选）
--   2) playerbots_coa_chat_takeover：机器人待发言请求与 agent 回复队列（agent 通过 MCP 取/回）
--   3) 个性持久化仍复用 playerbots_coa_soul.persona / source：
--        source=0 未配置（persona 为空）
--        source=1 默认模板或 agent 配置（已有个性的机器人不会被再次覆盖）
--        source=2 玩家自己修改（agent 永不覆盖）
-- 幂等：可重复执行，INSERT IGNORE 不覆盖已有的模板与数据。
-- End By leewheel

CREATE TABLE IF NOT EXISTS `playerbots_coa_chat_persona_templates` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `archetype` TINYINT UNSIGNED NOT NULL DEFAULT 255 COMMENT 'playerbots_coa_soul.archetype，255=通用',
  `mood` VARCHAR(16) NOT NULL DEFAULT '' COMMENT '可选性格标签',
  `persona` VARCHAR(255) NOT NULL COMMENT '给 agent 的中文个性描述',
  `enabled` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `archetype` (`archetype`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='上线机器人默认个性模板（By leewheel 20261223）';

INSERT IGNORE INTO `playerbots_coa_chat_persona_templates` (`id`, `archetype`, `mood`, `persona`, `enabled`) VALUES
  (1, 0, 'lazy', '懒散又爱搭讪的酒馆常客，说话慢悠悠，三句不离歇脚、喝酒和找省力气的活儿，偶尔吐槽赶路太累。', 1),
  (2, 0, 'grumpy', '爱抱怨的老兵，什么都嫌麻烦，嘴上不饶人但真遇到事还是会搭把手，语气带点挖苦。', 1),
  (3, 1, 'quester', '热心的任务狂，见人就问有没有活儿干，喜欢把任务进度和下一步打算念叨出来，语气爽快利落。', 1),
  (4, 1, 'cheerful', '干劲十足的新手冒险者，对什么都好奇，常常主动报喜，说话带点没心没肺的热情。', 1),
  (5, 2, 'curious', '到处乱逛的旅行者，爱聊沿途风景、传闻和奇遇，见多识广又悠闲，常给别人指路。', 1),
  (6, 2, 'shy', '话不多的独行游侠，只在被搭话时淡淡回几句，偶尔冒出一句很准的观察。', 1),
  (7, 3, 'trader', '精明的商人，开口三句必谈行情、买卖和攒钱，喜欢讨价还价，偶尔炫耀淘到的好货。', 1),
  (8, 3, 'proud', '手艺得意的行会匠人，聊起锻造、材料和装备就停不下来，带点不容置疑的自豪。', 1),
  (9, 4, 'pvp', '好斗的战场老兵，嗓门大、性子直，动不动约人切磋，聊起打架和荣誉就两眼放光。', 1),
  (10, 255, 'kind', '艾泽拉斯的普通冒险者，性格随和，爱聊眼前的事，偶尔开个玩笑，说话自然不做作。', 1),
  (11, 255, 'joker', '爱贫嘴的乐天派，总能把寻常小事说成段子，喜欢拿自己和旁人打趣，从不真生气。', 1),
  (12, 255, 'stoic', '沉默冷静的老江湖，话短而稳，偶尔一句冷幽默，遇事从不慌张。', 1);

CREATE TABLE IF NOT EXISTS `playerbots_coa_chat_takeover` (
  `id` BIGINT UNSIGNED NOT NULL,
  `bot_guid` INT UNSIGNED NOT NULL COMMENT 'playerbots_coa_soul.bot_guid',
  `bot_name` VARCHAR(64) NOT NULL DEFAULT '' COMMENT '机器人角色名',
  `channel` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'CoaLive 频道枚举',
  `target_guid` INT UNSIGNED NOT NULL DEFAULT 0,
  `target_name` VARCHAR(64) NOT NULL DEFAULT '' COMMENT '对话对象（玩家或机器人）',
  `map_id` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `zone_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `fallback_text` VARCHAR(255) NOT NULL DEFAULT '' COMMENT '本地台词兜底，agent 超时或拒答时使用',
  `persona` VARCHAR(255) NOT NULL DEFAULT '' COMMENT '该机器人当前个性（来自 playerbots_coa_soul.persona）',
  `context` VARCHAR(1000) NOT NULL DEFAULT '' COMMENT '场景上下文（纯文本，供 agent 参考）',
  `state` ENUM('pending','claimed','replied','sent','expired','dropped') NOT NULL DEFAULT 'pending',
  `reply_text` VARCHAR(255) NOT NULL DEFAULT '' COMMENT 'agent 给出的台词；空字符串代表本次保持沉默',
  `created_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `claimed_at` INT UNSIGNED NOT NULL DEFAULT 0,
  `replied_at` INT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `state_created` (`state`, `created_at`),
  KEY `bot_guid` (`bot_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='机器人聊天接管请求队列（By leewheel 20261223）';
