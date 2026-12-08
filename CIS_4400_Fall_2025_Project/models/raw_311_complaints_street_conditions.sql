-- raw_311_complaints.sql  
-- {{ config(materialized='incremental') }}

WITH union_311 AS
(
   SELECT *
<<<<<<< HEAD:CIS_4400_Fall_2025_Project/models/raw_311_complaints.sql
   FROM  `NYC_311_Complaints.bicycle_complaints_2014`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2015`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2016`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2017`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2018`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2019`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2020`
   UNION DISTINCT
   SELECT *
   FROM  `NYC_311_Complaints.bicycle_complaints_2021`
=======
   FROM  `NYC_311_Complaints.NYC_311_complaint_data_all_2025`
   WHERE  complaint_type = 'Street Condition'
>>>>>>> 6e24f3a6f946d439d3a18712f7bcb3b46104cf78:CIS_4400_Fall_2025_Project/models/raw_311_complaints_street_conditions.sql
)
SELECT *, current_timestamp() as loaded_at
FROM union_311  

--{% if is_incremental() %}
--  -- this filter will only be applied on incremental runs
--  where loaded_at > (select max(loaded_at) from {{ this }})
--{% endif %}
