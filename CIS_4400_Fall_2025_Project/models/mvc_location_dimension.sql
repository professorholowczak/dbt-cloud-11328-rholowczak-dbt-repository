-- location_dimension.sql
WITH location_columns AS
( 
     SELECT DISTINCT borough, zip_code, latitude, longitude, on_street_name, cross_street_name, off_street_name
     FROM {{ ref('raw_motor_vehicle_collisions') }}
     ORDER BY 1, 2
)
SELECT 
    row_number() OVER () AS location_dim_id,
    borough, zip_code, latitude, longitude, on_street_name, cross_street_name, off_street_name, current_timestamp() as loaded_at
FROM  location_columns
ORDER BY borough, zip_code, latitude, longitude, on_street_name, cross_street_name, off_street_name
