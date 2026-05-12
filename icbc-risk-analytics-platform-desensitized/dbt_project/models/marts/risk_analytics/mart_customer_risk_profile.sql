with base as (
  select c.customer_id, c.customer_name, c.kyc_risk_rating,
    sum(case when t.high_value_transaction_flag=1 then 1 else 0 end) high_value_txn_count,
    sum(case when t.cross_border_flag=1 then 1 else 0 end) cross_border_txn_count,
    max(coalesce(l.overdue_days,0)) max_overdue_days,
    sum(coalesce(l.outstanding_amount,0)) total_exposure
  from {{ ref('dim_customer') }} c
  left join {{ ref('fact_transactions') }} t on c.customer_id=t.customer_id
  left join {{ ref('fact_loan_exposure') }} l on c.customer_id=l.customer_id
  group by 1,2,3
)
select *,
  (case when kyc_risk_rating='HIGH' then 40 when kyc_risk_rating='MEDIUM' then 20 else 5 end)
  + least(high_value_txn_count*10,30) + least(cross_border_txn_count*10,20)
  + case when max_overdue_days>=60 then 30 when max_overdue_days>=30 then 15 else 0 end as risk_score,
  {{ risk_band("risk_score") }} as calculated_risk_band,
  {{ audit_columns() }}
from base
