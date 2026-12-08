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
SELECT *, current_timestamp() as loaded_at
FROM union_mvc

--{% if is_incremental() %}
--  -- this filter will only be applied on incremental runs
--  where loaded_at > (select max(loaded_at) from {{ this }})
--{% endif %}
