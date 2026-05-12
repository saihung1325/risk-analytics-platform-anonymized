select account_id, customer_id, branch_id, account_type, currency_code, account_status, opened_date, {{ audit_columns() }} from {{ ref('stg_accounts') }}
