-- create new schema for addresses data to be stored in the database
CREATE SCHEMA locations;			
--Check for created schemas if exists			
select * from information_schema.schemata;			
				
-- Create table with the corresponding columns inside the created schema named taxi_trips			
CREATE TABLE IF NOT EXISTS locations.addresses			
(			
location_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),			
borough character(10000) COLLATE pg_catalog."default",			
zone character(10000) COLLATE pg_catalog."default",			
service_zone character(10000) COLLATE pg_catalog."default",			
CONSTRAINT addresses_pkey PRIMARY KEY (location_id)			
)			
-- Query the table if created successfully for verification			
select * from locations.addresses;			
			
-- Insert the actual data into the created table if it doesnot have a foreign key column that depends on creation of another table which provides the foreign key column 			
-- In this case i was just importing my data which had all values for each column so the foreign key column didnot cause issues			
-- Used import because the file has many rows otherwise SQL can also help in adding data into the table.			
-- - Right click on table created			
-- - Select import/export command			
-- - select the csv/excel file to be imported making sure the file has matching columns as to those created in the table with the same arrangement			
-- - Click Ok to start processing and if successfull a success message is shown if not a failed			
-- Query the table again to check if data now exists			
select * from locations.addresses			
			
-- Create taxi_zone_locations_new table			
CREATE TABLE IF NOT EXISTS locations.taxi_zone_locations_new			
(			
object_id integer,			
shape_leng numeric,			
shape_area numeric,			
zone character varying(255) COLLATE pg_catalog."default",			
location_id integer,			
borough character varying(100) COLLATE pg_catalog."default",			
lon numeric,			
lat numeric,			
geometry text COLLATE pg_catalog."default"			
)			
-- Import data from googlesheets to the table			
-- Query from taxi_locations table to verify if data was successfully imported 			
select * from locations.taxi_zone_locations_new			
			