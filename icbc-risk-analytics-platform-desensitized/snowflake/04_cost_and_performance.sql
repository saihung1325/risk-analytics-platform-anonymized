-- Reference performance and cost controls.
ALTER WAREHOUSE BANKING_INGEST_WH SET AUTO_SUSPEND = 60;
ALTER WAREHOUSE BANKING_TRANSFORM_WH SET AUTO_SUSPEND = 120;
ALTER WAREHOUSE BANKING_ANALYTICS_WH SET AUTO_SUSPEND = 120;

-- Use query tags for workload attribution.
ALTER SESSION SET QUERY_TAG = 'banking-risk-analytics-platform';

-- Example clustering choices for high-volume facts.
-- Apply after dbt materializes the table in a real deployment.
-- ALTER TABLE ICBC_BANKING_ANALYTICS.CORE.FACT_TRANSACTIONS CLUSTER BY (TO_DATE(transaction_ts), account_id);
-- ALTER TABLE ICBC_BANKING_ANALYTICS.CORE.FACT_LOAN_EXPOSURE CLUSTER BY (branch_id, loan_status);
