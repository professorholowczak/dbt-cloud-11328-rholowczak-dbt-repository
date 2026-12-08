WITH cf_columns AS
( 
     SELECT DISTINCT contributing_factor_vehicle_1, contributing_factor_vehicle_2, contributing_factor_vehicle_3, contributing_factor_vehicle_4, contributing_factor_vehicle_5
     FROM {{ ref('raw_motor_vehicle_collisions') }}
     ORDER BY 1, 2, 3, 4, 5
)
SELECT 
    row_number() OVER () AS contributing_factor_dim_id,
    contributing_factor_vehicle_1, contributing_factor_vehicle_2, contributing_factor_vehicle_3, contributing_factor_vehicle_4, contributing_factor_vehicle_5
FROM  cf_columns
ORDER BY contributing_factor_vehicle_1, contributing_factor_vehicle_2, contributing_factor_vehicle_3, contributing_factor_vehicle_4, contributing_factor_vehicle_5

