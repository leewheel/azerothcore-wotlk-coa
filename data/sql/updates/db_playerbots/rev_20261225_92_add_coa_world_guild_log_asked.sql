-- rev_20261225_92_add_coa_world_guild_log_asked.sql
-- Add asked column for coa_world_guild_log schema compatibility.
ALTER TABLE `coa_world_guild_log` ADD COLUMN `asked` smallint unsigned NOT NULL DEFAULT 0;
