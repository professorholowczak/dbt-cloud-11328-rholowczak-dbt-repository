-- raw_311_complaints.sql  
-- {{ config(materialized='incremental') }}

WITH union_311 AS
(
   SELECT * EXCEPT (due_date)
   FROM  `NYC_311_Complaints.NYC_311_complaint_data_all_2025`
   WHERE  complaint_type = 'Street Condition'
)
SELECT *, current_timestamp() as loaded_at
FROM union_311  

--{% if is_incremental() %}
--  -- this filter will only be applied on incremental runs
--  where loaded_at > (select max(loaded_at) from {{ this }})
--{% endif %}
