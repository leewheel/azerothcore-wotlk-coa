-- By leewheel 20261224
-- 修复邮件附件与背包、拍卖行重复引用导致的 mail_items.PRIMARY 1062 冲突（幂等，可重复执行）
-- 处理原则与 rev_20261215_20_fix_multi_owned_item_refs.sql 一致：
-- 同一 item_guid 只能有一处有效持有，背包行是上架或寄出后的残留，不删除物品本身

-- 一、物品已挂在拍卖行，删除背包残留行
DELETE ci FROM character_inventory ci
  INNER JOIN auctionhouse a ON a.itemguid = ci.item;

-- 二、物品已作为邮件附件寄出，删除背包残留行
DELETE ci FROM character_inventory ci
  INNER JOIN mail_items mi ON mi.item_guid = ci.item;

-- 三、同一件物品既在拍卖行又在邮件：上架时刻（a.time 减一天）晚于邮件投递的，
--     邮件附件是陈旧链接，删链接，拍卖挂单保留
DELETE mi FROM mail_items mi
  INNER JOIN auctionhouse a ON a.itemguid = mi.item_guid
  INNER JOIN mail m ON m.id = mi.mail_id
 WHERE m.money = 0 AND m.cod = 0 AND (a.time - 86400) > m.deliver_time;

-- 四、同步邮件的 has_items 标记
UPDATE mail m
  LEFT JOIN mail_items mi ON mi.mail_id = m.id
   SET m.has_items = (mi.mail_id IS NOT NULL)
 WHERE m.has_items <> (mi.mail_id IS NOT NULL);

-- 五、将 item_instance.owner_guid 与唯一有效持有者对齐
UPDATE item_instance ii
  INNER JOIN auctionhouse a ON a.itemguid = ii.guid
   SET ii.owner_guid = a.itemowner
 WHERE ii.owner_guid <> a.itemowner;

UPDATE item_instance ii
  INNER JOIN mail_items mi ON mi.item_guid = ii.guid
  LEFT JOIN auctionhouse a ON a.itemguid = ii.guid
   SET ii.owner_guid = mi.receiver
 WHERE a.itemguid IS NULL AND ii.owner_guid <> mi.receiver;
-- End By leewheel
