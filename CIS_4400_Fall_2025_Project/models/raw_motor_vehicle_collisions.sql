WITH union_mvc AS
(
   SELECT *
   FROM  `NYC_Motor_Vehicle_Collisions.NYC_Motor_Vehicle_Collisions_data_all_2022`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_Motor_Vehicle_Collisions.NYC_Motor_Vehicle_Collisions_data_all_2023`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_Motor_Vehicle_Collisions.NYC_Motor_Vehicle_Collisions_data_all_2024`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_Motor_Vehicle_Collisions.NYC_Motor_Vehicle_Collisions_data_all_2025`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_Motor_Vehicle_Collisions.NYC_Motor_Vehicle_Collisions_data_all_2026`
)
SELECT collision_id, crash_date, crash_time,
       COALESCE(borough, 'No Borough') AS borough,
       COALESCE(zip_code, 'No ZipCode') AS zip_code,
       COALESCE(latitude, 'No Latitude') AS latitude,
       COALESCE(longitude, 'No Longitude') AS longitude,
       COALESCE(on_street_name, 'No On Street Name') AS on_street_name,
       COALESCE(cross_street_name, 'No Cross Street Name') AS cross_street_name,
       COALESCE(off_street_name, 'No off street name') AS off_street_name, current_timestamp() as loaded_at,
       number_of_persons_injured, number_of_persons_killed, number_of_pedestrians_injured, 
       number_of_pedestrians_killed, number_of_cyclist_injured, number_of_cyclist_killed, 
       number_of_motorist_injured, number_of_motorist_killed,
       COALESCE(contributing_factor_vehicle_1, 'No Contributing Factor 1') AS contributing_factor_vehicle_1,
       COALESCE(contributing_factor_vehicle_2, 'No Contributing Factor 2') AS contributing_factor_vehicle_2,
       COALESCE(contributing_factor_vehicle_3, 'No Contributing Factor 3') AS contributing_factor_vehicle_3,
       COALESCE(contributing_factor_vehicle_4, 'No Contributing Factor 4') AS contributing_factor_vehicle_4,
       COALESCE(contributing_factor_vehicle_5, 'No Contributing Factor 5') AS contributing_factor_vehicle_5,
       COALESCE(vehicle_type_code1, 'No Vehicle Type 1') AS vehicle_type_code1,
       COALESCE(vehicle_type_code1, 'No Vehicle Type 2') AS vehicle_type_code2,
       COALESCE(vehicle_type_code1, 'No Vehicle Type 3') AS vehicle_type_code3,
       COALESCE(vehicle_type_code1, 'No Vehicle Type 4') AS vehicle_type_code4,
       COALESCE(vehicle_type_code1, 'No Vehicle Type 5') AS vehicle_type_code5
FROM union_mvc

--{% if is_incremental() %}
--  -- this filter will only be applied on incremental runs
--  where loaded_at > (select max(loaded_at) from {{ this }})
--{% endif %}
