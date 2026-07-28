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
plan_type,
region,
specialty,
network_status
FROM {{ ref('int_authorization_enriched') }}