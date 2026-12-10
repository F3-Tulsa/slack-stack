-- Historical QSignups DDL kept for the importer fixture.
-- The live schema is f3ttown_<stage>, created by db/migrations.
-- Do not run this file against a database.
CREATE INDEX idx_master_team_qpax_date
ON qsignups_master(team_id, q_pax_id, event_date);

CREATE INDEX idx_master_team_date
ON qsignups_master(team_id, event_date);

CREATE INDEX idx_master_team_ao_date
ON qsignups_master(team_id, ao_channel_id, event_date);

CREATE INDEX idx_aos_team
ON qsignups_aos(team_id);
