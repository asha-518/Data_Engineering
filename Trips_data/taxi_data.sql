-----create schemas 
CREATE SCHEMA trip_data;
--Check for created schemas if exists		
select * from information_schema.schemata;	
---Create table for taxi trip data	
CREATE TABLE IF NOT EXISTS trip_data.taxi_trips	
(	
vendor_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),	
tpep_pickup_datetime TIMESTAMP,	
tpep_dropoff_date_time TIMESTAMP,	
passenger_count INTEGER,	
trip_distance NUMERIC(6,2),	
record_date_id INTEGER,	
store_and_fwd_flag CHAR(10),	
pu_location_id INTEGER,	
do_location_id INTEGER,	
payment_type INTEGER,	
fare_amount NUMERIC(8,2),	
extra NUMERIC(8,2),	
mta_tax NUMERIC(6,2),	
tip_amount NUMERIC(8,2),	
tolls_amount NUMERIC(8,2),	
improvement_surcharge NUMERIC(8,2),	
total_amount NUMERIC(10,2)	
)
--Query the table if created successfully for verification	
select * from trip_data.taxi_trips;	
---create vendors table to add vendor data		
CREATE TABLE IF NOT EXISTS trip_data.vendors		
(		
vendor_id integer NOT NULL GENERATED ALWAYS AS IDENTITY ( INCREMENT 1 START 1 MINVALUE 1 MAXVALUE 2147483647 CACHE 1 ),		
name character varying(255) COLLATE pg_catalog."default",		
CONSTRAINT vendors_pkey PRIMARY KEY (vendor_id)		
)		
---Insert data into the vendor table		
INSERT INTO trip_data.vendors (name)		
VALUES ('Ibrah');		
---query vendors table to verify if data is successfully inserted		
SELECT * FROM trip_data.vendors;			