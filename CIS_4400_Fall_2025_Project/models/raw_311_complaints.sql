-- raw_311_complaints.sql  
-- {{ config(materialized='incremental') }}

WITH union_311 AS
(
   SELECT unique_key, created_date, closed_date, agency, agency_name, complaint_type, descriptor, incident_zip, incident_address, street_name, cross_street_1, cross_street_2, 
   intersection_street_1, intersection_street_2, address_type, city, bbl, status, resolution_description, resolution_action_updated_date, 
   community_board, council_district, police_precinct, borough, open_data_channel_type, park_facility_name, park_borough, 
   latitude, longitude, location_type, landmark, descriptor_2, facility_type
   FROM  `NYC_311_Complaints.NYC_311_complaint_data_all_2025`
   WHERE  complaint_type = 'Street Condition'
)
SELECT *, current_timestamp() as loaded_at
FROM union_311  

--{% if is_incremental() %}
--  -- this filter will only be applied on incremental runs
--  where loaded_at > (select max(loaded_at) from {{ this }})
--{% endif %}
