select
  customer_id,
  customer_name,
  upper(customer_segment) as customer_segment,
  upper(kyc_risk_rating) as kyc_risk_rating,
  onboarding_date,
  upper(country_code) as country_code,
  {{ audit_columns() }}
from {{ source('raw_banking', 'CUSTOMERS') }}
