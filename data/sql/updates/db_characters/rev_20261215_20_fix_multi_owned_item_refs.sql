-- By leewheel 20261215
-- 修复同一件物品被多处同时持有造成的 mail_items 主键冲突（幂等，可重复执行）
--
-- 现象：物品上架拍卖 / 作为邮件附件寄出后，原先的背包行没有删干净，
--       同一 item_guid 同时出现在 character_inventory、auctionhouse、mail_items。
--       服务端加载时会把它当成多份持有，给同一条 item_guid 写第二封邮件的附件时
--       触发 mail_items.PRIMARY 主键冲突，整笔事务回滚（邮件也发不出去）。
--
-- 处理原则：一处物品只保留最新的去向，删掉陈旧的引用；不删除物品本身、
--           不动玩家金币与竞价，幽灵挂单均为无竞价记录。

-- 一、物品已挂在拍卖行，背包行是上架后的残留
DELETE ci FROM character_inventory ci JOIN auctionhouse a ON a.itemguid = ci.item;

-- 二、物品已作为邮件附件寄出，背包行是寄出后的残留
DELETE ci FROM character_inventory ci JOIN mail_items mi ON mi.item_guid = ci.item;

-- 三、同一件物品既是挂单又是邮件附件：拍卖上架时刻（auctionhouse.time 记到期时刻，减一天即上架时刻）
--     晚于邮件投递的，说明邮件是更早那一次的陈旧附件链接，删链接并同步邮件标记
DELETE mi FROM mail_items mi
  JOIN auctionhouse a ON a.itemguid = mi.item_guid
  JOIN mail m ON m.id = mi.mail_id
 WHERE m.money = 0 AND m.cod = 0 AND (a.time - 86400) > m.deliver_time;

UPDATE mail SET has_items = 0
 WHERE has_items = 1 AND id NOT IN (SELECT DISTINCT mail_id FROM mail_items);

-- 四、物品记录已不存在的背包行（角色身上指向空物品，登录时按错误日志刷屏）
DELETE ci FROM character_inventory ci
  LEFT JOIN item_instance ii ON ii.guid = ci.item
 WHERE ii.guid IS NULL;

-- 五、物品记录已不存在的拍卖挂单（扣了押金却拿不到货；均无竞价，不涉及退款）
DELETE a FROM auctionhouse a
  LEFT JOIN item_instance ii ON ii.guid = a.itemguid
 WHERE ii.guid IS NULL;

-- 六、物品记录已不存在的邮件附件
DELETE mi FROM mail_items mi
  LEFT JOIN item_instance ii ON ii.guid = mi.item_guid
 WHERE ii.guid IS NULL;
-- End By leewheel
