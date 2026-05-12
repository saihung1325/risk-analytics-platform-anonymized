{{ config(materialized='incremental', unique_key='transaction_id', cluster_by=['transaction_date','account_id']) }}
select
  t.transaction_id, t.account_id, a.customer_id, a.branch_id, cast(t.transaction_ts as date) as transaction_date,
  t.transaction_ts, t.transaction_type, t.channel, t.amount, t.currency_code, t.counterparty_country, t.transaction_status,
  case when t.amount >= 100000 then 1 else 0 end as high_value_transaction_flag,
  case when t.counterparty_country not in ('CN','HK') then 1 else 0 end as cross_border_flag,
  {{ audit_columns() }}
from {{ ref('stg_transactions') }} t
left join {{ ref('stg_accounts') }} a on t.account_id = a.account_id
{% if is_incremental() %}
where t.transaction_ts > (select coalesce(max(transaction_ts), '1900-01-01') from {{ this }})
{% endif %}
