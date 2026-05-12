select customer_id, customer_name, customer_segment, kyc_risk_rating, onboarding_date, country_code, {{ audit_columns() }} from {{ ref('stg_customers') }}
