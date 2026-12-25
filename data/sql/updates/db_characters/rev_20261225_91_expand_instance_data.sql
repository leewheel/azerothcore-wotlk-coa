-- rev_20261225_91_expand_instance_data.sql
-- Widen characters.instance.data from tinytext to text (matches SquidBots schema).
ALTER TABLE `instance` MODIFY COLUMN `data` text NOT NULL;
