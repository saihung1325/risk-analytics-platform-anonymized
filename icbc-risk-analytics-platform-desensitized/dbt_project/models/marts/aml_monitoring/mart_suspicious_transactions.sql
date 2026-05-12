select customer_id, account_id, transaction_date,
  count(*) as transaction_count,
  sum(amount) as total_amount,
  sum(high_value_transaction_flag) as high_value_transaction_count,
  sum(cross_border_flag) as cross_border_transaction_count,
  case when sum(amount) >= 200000 or sum(high_value_transaction_flag) >= 2 or sum(cross_border_flag) >= 2 then 1 else 0 end as aml_alert_flag,
  {{ audit_columns() }}
from {{ ref('fact_transactions') }}
where transaction_status = 'SUCCESS'
group by 1,2,3
having aml_alert_flag = 1
