SELECT
a.authorization_id,
a.member_id,
a.provider_id,
a.review_type,
a.request_date,
a.decision_date,
a.turnaround_days,
a.status,
a.sla_target_days,
a.sla_met,
a.is_appeal,
m.plan_type,
m.region,
p.specialty,
p.network_status
FROM {{ ref('stg_um_authorization') }} a
LEFT JOIN {{ ref('stg_member') }} m
ON a.member_id = m.member_id
AND a.request_date BETWEEN m.effective_date AND COALESCE(m.end_date, '9999-12-31')
LEFT JOIN {{ ref('stg_provider') }} p
ON a.provider_id = p.provider_id