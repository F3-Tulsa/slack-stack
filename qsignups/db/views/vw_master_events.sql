-- Historical QSignups DDL kept for the importer fixture.
-- The live schema is f3ttown_<stage>, created by db/migrations.
-- Do not run this file against a database.
CREATE OR REPLACE VIEW vw_master_events AS
SELECT m.*, a.ao_display_name, a.ao_location_subtitle
FROM qsignups_master m
LEFT JOIN qsignups_aos a
ON m.team_id = a.team_id
  AND m.ao_channel_id = a.ao_channel_id
;
