-- Business rule: a member should never have two "current" rows at once,
-- and effective_date ranges for the same member should never overlap.
-- This is the automated version of the exact bug I found manually during
-- the Type 1 -> Type 2 refactor -- now it's caught automatically, every run.
SELECT
a.member_id,
a.member_key AS member_key_a,
b.member_key AS member_key_b,
a.effective_date AS a_start,
a.end_date AS a_end,
b.effective_date AS b_start,
b.end_date AS b_end
FROM {{ ref('stg_member') }} a
JOIN {{ ref('stg_member') }} b
ON a.member_id = b.member_id
AND a.member_key != b.member_key
AND a.effective_date <= COALESCE(b.end_date, '9999-12-31')
AND COALESCE(a.end_date, '9999-12-31') >= b.effective_date