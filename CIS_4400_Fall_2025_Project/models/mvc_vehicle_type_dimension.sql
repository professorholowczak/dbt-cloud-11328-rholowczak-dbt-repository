WITH vehicle_type_columns AS
( 
     SELECT DISTINCT vehicle_type_code1, vehicle_type_code2, vehicle_type_code_3, vehicle_type_code_4, vehicle_type_code_5
     FROM {{ ref('raw_motor_vehicle_collisions') }}
     ORDER BY 1, 2, 3, 4, 5
)
SELECT 
    row_number() OVER () AS vehicle_type_dim_id,
    vehicle_type_code1, vehicle_type_code2, vehicle_type_code_3, vehicle_type_code_4, vehicle_type_code_5
FROM  vehicle_type_columns
ORDER BY vehicle_type_code1, vehicle_type_code2, vehicle_type_code_3, vehicle_type_code_4, vehicle_type_code_5

