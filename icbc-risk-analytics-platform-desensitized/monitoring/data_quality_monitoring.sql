-- Example checks for operational monitoring dashboards.
select 'transactions_without_customer' as check_name, count(*) as failed_records
from ICBC_BANKING_ANALYTICS.CORE.FACT_TRANSACTIONS
where customer_id is null
union all
select 'negative_transaction_amount', count(*)
from ICBC_BANKING_ANALYTICS.CORE.FACT_TRANSACTIONS
where amount < 0
union all
select 'loan_outstanding_above_principal', count(*)
from ICBC_BANKING_ANALYTICS.CORE.FACT_LOAN_EXPOSURE
where outstanding_amount > principal_amount;
