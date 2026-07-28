SELECT
member_key,
member_id,
plan_type,
region,
age_band,
effective_date,
end_date,
is_current
FROM {{ source('raw', 'dim_member') }}