SELECT
authorization_id,
member_id,
provider_id,
review_type,
request_date,
decision_date,
turnaround_days,
status,
sla_target_days,
sla_met,
is_appeal,
original_authorization_id,
service_category
FROM {{ source('raw', 'fact_um_authorization') }}

-- dbt run --select stg_um_authorization