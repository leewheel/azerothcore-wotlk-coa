-- 汉化：18 个「声名显赫宝箱」的物品描述
-- 上游 rev_20261201_24（原 rev_20261129_13）只把 'Gear selectable...' 换成 'Random gear...'，仍是英文；
-- 物品名在客户端 Item/Name/zhCN.loc 里已有中文（声名显赫宝箱），但 Item/Description/zhCN.loc 是空的，
-- 所以 tooltip 的描述直接取 item_template.description，必须汉化。
-- 版本标记 @Classic@ / @The Burning Crusade@ / @Wrath of the Lich King@ 原样保留（客户端渲染成版本标签，
-- 与物品名 .loc 里保留英文括号的处理一致）。
-- By leewheel 20261201

-- Classic 单条
UPDATE `item_template` SET `description` = '@Classic@需要满级才能打开，内含：\n - 与你属性类型相符的随机装备。'
WHERE `entry` = 1287304;

-- Classic + 通用套装代币
UPDATE `item_template` SET `description` = '@Classic@需要满级才能打开，内含：\n - 与你属性类型相符的随机装备。\n - 有几率获得一个或多个通用套装代币。'
WHERE `entry` IN (1287306, 1287307, 1287308, 1287309, 1287310, 1287311);

-- 燃情远征 单条
UPDATE `item_template` SET `description` = '@The Burning Crusade@需要满级才能打开，内含：\n - 与你属性类型相符的随机装备。'
WHERE `entry` = 1297304;

-- 巫妖王之怒 + 通用套装代币 + 传说附魔
UPDATE `item_template` SET `description` = '@Wrath of the Lich King@需要满级才能打开，内含：\n - 与你属性类型相符的随机装备。\n - 有几率获得一个或多个通用套装代币。\n - 一件全新传说附魔。'
WHERE `entry` = 1297305;

-- 燃情远征 + 已解锁的通用套装代币
UPDATE `item_template` SET `description` = '@The Burning Crusade@需要满级才能打开，内含：\n - 与你属性类型相符的随机装备。\n - 有几率获得一个或多个你已解锁的通用套装代币。'
WHERE `entry` IN (1297310, 1297311, 1297312, 1297313, 1297314, 1297315, 1297316, 1297317, 1297318);

-- End By leewheel
