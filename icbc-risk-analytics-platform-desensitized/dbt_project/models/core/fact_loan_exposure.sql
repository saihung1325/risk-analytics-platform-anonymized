select
  loan_id, customer_id, branch_id, loan_product, principal_amount, outstanding_amount, overdue_days, loan_status, start_date, maturity_date,
  case when overdue_days >= 90 then 'STAGE_3' when overdue_days >= 30 then 'STAGE_2' else 'STAGE_1' end as credit_stage,
  {{ audit_columns() }}
from {{ ref('stg_loans') }}
