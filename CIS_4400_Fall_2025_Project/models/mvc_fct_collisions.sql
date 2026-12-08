-- fct_311_complaints.sql
{{
    config(
        materialized='table'
    )
}}

WITH mvc_vehicle_type_dimension AS 
(
  SELECT * FROM {{ ref('mvc_vehicle_type_dimension') }}
),
mvc_location_dimension AS 
(
  SELECT * FROM {{ ref('mvc_location_dimension') }}
),
mvc_contributing_factors_dimension AS 
(
  SELECT * FROM {{ ref('mvc_contributing_factors_dimension') }}
),
date_dimension AS 
(
  SELECT * FROM {{ ref('date_dimension') }}
),
all_collisions AS
(
   SELECT * FROM  {{ ref('raw_motor_vehicle_collisions') }}
)
SELECT vtd.vehicle_type_dim_id,  cfd.contributing_factor_dim_id, ld.location_dim_id, dd.date_dim_id, 
SUM(number_of_persons_injured) AS number_of_persons_injured,
SUM(number_of_persons_killed) AS number_of_persons_killed,
SUM(number_of_pedestrians_injured) AS number_of_pedestrians_injured,
SUM(number_of_pedestrians_killed) AS number_of_pedestrians_killed,
SUM(number_of_cyclist_injured) AS number_of_cyclist_injured,
SUM(number_of_cyclist_killed) AS number_of_cyclist_killed,
SUM(number_of_motorist_injured) AS number_of_motorist_injured,
SUM(number_of_motorist_killed) AS number_of_motorist_killed,
COUNT(*) AS number_of_collisions
FROM   all_collisions ac 
       INNER JOIN mvc_vehicle_type_dimension vtd
         USING (vehicle_type_code1, vehicle_type_code2, vehicle_type_code_3, vehicle_type_code_4, vehicle_type_code_5)
       INNER JOIN mvc_contributing_factors_dimension cfd
         USING (contributing_factor_vehicle_1, contributing_factor_vehicle_2, contributing_factor_vehicle_3, contributing_factor_vehicle_4, contributing_factor_vehicle_5)
       INNER JOIN mvc_location_dimension ld
         USING (borough, zip_code, latitude, longitude, on_street_name, cross_street_name, off_street_name)
       INNER JOIN date_dimension dd ON EXTRACT(DATE FROM ac.crash_date) = dd.full_date
GROUP BY vtd.vehicle_type_dim_id,  cfd.contributing_factor_dim_id, ld.location_dim_id, dd.date_dim_id