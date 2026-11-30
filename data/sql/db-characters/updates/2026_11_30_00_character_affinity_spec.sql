-- mod-affinity: one affinity per specialization from the choice level. Only for a table created
-- before this file; a fresh install gets the column from the base file, which the updater may apply
-- after this one, hence the guard on the table existing.
SET @has_table := (SELECT COUNT(*) FROM information_schema.TABLES WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'character_affinity');
SET @has_column := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'character_affinity' AND COLUMN_NAME = 'pool_id_2');
SET @sql := IF(@has_table = 1 AND @has_column = 0,
    'ALTER TABLE `character_affinity` ADD COLUMN `pool_id_2` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT ''second specialization, 0 = shares pool_id (below the choice level)'' AFTER `offer_id`',
    'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
