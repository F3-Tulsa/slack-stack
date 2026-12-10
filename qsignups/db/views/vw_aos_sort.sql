-- Historical QSignups DDL kept for the importer fixture.
-- The live schema is f3ttown_<stage>, created by db/migrations.
-- Do not run this file against a database.
CREATE OR REPLACE VIEW vw_aos_sort AS
SELECT *
FROM qsignups_aos
ORDER BY REPLACE(ao_display_name, 'The ', '')
