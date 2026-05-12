select
  c.customer_id, c.customer_name, c.customer_segment, c.kyc_risk_rating, c.country_code,
  count(distinct a.account_id) as account_count,
  count(distinct l.loan_id) as loan_count,
  coalesce(sum(t.amount),0) as lifetime_transaction_amount,
  coalesce(sum(l.outstanding_amount),0) as total_outstanding_loan_amount,
  max(t.transaction_ts) as last_transaction_ts,
  {{ audit_columns() }}
from {{ ref('dim_customer') }} c
left join {{ ref('dim_account') }} a on c.customer_id = a.customer_id
left join {{ ref('fact_transactions') }} t on a.account_id = t.account_id
left join {{ ref('fact_loan_exposure') }} l on c.customer_id = l.customer_id
group by 1,2,3,4,5
