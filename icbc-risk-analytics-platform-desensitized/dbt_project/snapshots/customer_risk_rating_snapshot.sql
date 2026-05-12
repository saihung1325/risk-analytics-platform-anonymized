{% snapshot customer_risk_rating_snapshot %}
{{ config(target_schema='AUDIT', unique_key='customer_id', strategy='check', check_cols=['kyc_risk_rating','customer_segment']) }}
select customer_id, customer_segment, kyc_risk_rating from {{ ref('stg_customers') }}
{% endsnapshot %}
