-- Historical QSignups DDL kept for the importer fixture.
-- The live schema is f3ttown_<stage>, created by db/migrations.
-- Do not run this file against a database.
ALTER TABLE `qsignups_master`
ADD COLUMN `event_end_time` VARCHAR(255) NULL AFTER `event_time`;
ALTER TABLE `qsignups_weekly`
ADD COLUMN `event_end_time` VARCHAR(45) NULL AFTER `event_time`;
