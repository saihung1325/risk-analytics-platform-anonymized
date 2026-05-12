USE ROLE SYSADMIN;
USE DATABASE ICBC_BANKING_ANALYTICS;
USE SCHEMA RAW;

CREATE FILE FORMAT IF NOT EXISTS CSV_STANDARD_FORMAT
TYPE = CSV
FIELD_DELIMITER = ','
SKIP_HEADER = 1
FIELD_OPTIONALLY_ENCLOSED_BY = '"'
NULL_IF = ('NULL', 'null', '')
TRIM_SPACE = TRUE;

CREATE STAGE IF NOT EXISTS BANKING_RAW_STAGE
FILE_FORMAT = CSV_STANDARD_FORMAT;

CREATE TABLE IF NOT EXISTS RAW.CUSTOMERS (
  customer_id STRING,
  customer_name STRING,
  customer_segment STRING,
  kyc_risk_rating STRING,
  onboarding_date DATE,
  country_code STRING,
  load_batch_id STRING,
  loaded_at TIMESTAMP_NTZ
);

CREATE TABLE IF NOT EXISTS RAW.ACCOUNTS (
  account_id STRING,
  customer_id STRING,
  branch_id STRING,
  account_type STRING,
  currency_code STRING,
  account_status STRING,
  opened_date DATE,
  load_batch_id STRING,
  loaded_at TIMESTAMP_NTZ
);

CREATE TABLE IF NOT EXISTS RAW.TRANSACTIONS (
  transaction_id STRING,
  account_id STRING,
  transaction_ts TIMESTAMP_NTZ,
  transaction_type STRING,
  channel STRING,
  amount NUMBER(18,2),
  currency_code STRING,
  counterparty_country STRING,
  transaction_status STRING,
  load_batch_id STRING,
  loaded_at TIMESTAMP_NTZ
);

CREATE TABLE IF NOT EXISTS RAW.LOANS (
  loan_id STRING,
  customer_id STRING,
  branch_id STRING,
  loan_product STRING,
  principal_amount NUMBER(18,2),
  outstanding_amount NUMBER(18,2),
  overdue_days NUMBER,
  loan_status STRING,
  start_date DATE,
  maturity_date DATE,
  load_batch_id STRING,
  loaded_at TIMESTAMP_NTZ
);

CREATE TABLE IF NOT EXISTS RAW.BRANCHES (
  branch_id STRING,
  branch_name STRING,
  city STRING,
  province STRING,
  region STRING,
  load_batch_id STRING,
  loaded_at TIMESTAMP_NTZ
);
