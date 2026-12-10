-- Historical QSignups DDL kept for the importer fixture.
-- The live schema is f3ttown_<stage>, created by db/migrations.
-- Do not run this file against a database.
ALTER TABLE `qsignups_regions`
ADD COLUMN `google_calendar_id` VARCHAR(45) NULL AFTER `weekly_ao_reminders`;
ALTER TABLE `qsignups_master`
ADD COLUMN `google_event_id` VARCHAR(45) NULL AFTER `team_id`;
