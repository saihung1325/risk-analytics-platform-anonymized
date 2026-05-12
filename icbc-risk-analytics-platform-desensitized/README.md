## Summary

This repository demonstrates an banking data engineering platform inspired by ICBC. It does not contain confidential or real customer data. It is a realistic reference implementation designed to show how to structure, govern, and optimize a Snowflake/dbt analytics platform for financial services.

The project follows a modern ELT pattern:

```text
Core Banking / Cards / Loans / Branch Systems
        ↓
Python ingestion and Snowflake stages
        ↓
Snowflake RAW schema
        ↓
dbt staging models
        ↓
dbt core conformed models
        ↓
Risk, AML, Customer 360, and Regulatory marts
        ↓
BI, risk operations, compliance, and management reporting
```

Key capabilities shown:

- End-to-end ELT design on Snowflake
- dbt layered modeling: staging, core, and marts
- Customer, account, transaction, loan, AML, and regulatory reporting models
- Data quality tests, source freshness, relationships, and custom assertions
- Snowflake RBAC, warehouse sizing, clustering, and cost-control considerations
- Airflow orchestration pattern for ingestion and dbt execution
- GitHub Actions CI for SQL quality checks and dbt validation
- Clear separation of raw, governed, and analytics-ready data layers

## Business Use Cases

### Customer 360
Builds a consolidated customer profile across customer master, accounts, transactions, and loans. This supports relationship managers, customer analytics teams, and risk teams.

### AML Transaction Monitoring
Flags potentially suspicious transaction patterns such as high-value transactions, rapid transaction frequency, cross-border activity, and repeated failed transactions.

### Credit Risk and Loan Portfolio Analytics
Creates loan-level and customer-level risk indicators including overdue amounts, repayment status, exposure, utilization, and risk bands.

### Regulatory Reporting
Produces controlled reporting marts with traceable transformation logic, schema tests, and lineage through dbt documentation.

## Repository Structure

```text
.
├── README.md
├── docs/
│   ├── architecture.md
│   ├── data_model.md
│   ├── governance.md
├── snowflake/
│   ├── 01_roles_and_grants.sql
│   ├── 02_warehouse_database_schema.sql
│   ├── 03_file_formats_and_stages.sql
│   └── 04_cost_and_performance.sql
├── ingestion/
│   ├── load_csv_to_snowflake.py
│   └── sample_data_desensitized/
├── dbt_project/
│   ├── dbt_project.yml
│   ├── packages.yml
│   ├── profiles.yml.example
│   ├── models/
│   │   ├── staging/
│   │   ├── core/
│   │   └── marts/
│   │       ├── customer_analytics/
│   │       ├── risk_analytics/
│   │       ├── aml_monitoring/
│   │       └── regulatory_reporting/
│   ├── macros/
│   ├── snapshots/
│   └── tests/
├── orchestration/
│   └── airflow_banking_elt_dag.py
├── terraform/
│   └── snowflake_reference.tf
├── monitoring/
│   └── data_quality_monitoring.sql
├── .github/workflows/dbt_ci.yml
├── requirements.txt
├── .env.example
└── .gitignore
```

## Data Model Overview

### RAW Layer
The raw layer stores loaded source data with minimal transformation. It is used for auditability and replay.

Example raw objects:

- `RAW.CUSTOMERS`
- `RAW.ACCOUNTS`
- `RAW.TRANSACTIONS`
- `RAW.LOANS`
- `RAW.BRANCHES`

### STAGING Layer
The staging layer standardizes column names, data types, timestamps, and source-specific values.

Example staging models:

- `stg_customers`
- `stg_accounts`
- `stg_transactions`
- `stg_loans`
- `stg_branches`

### CORE Layer
The core layer creates conformed dimensions and facts for shared enterprise use.

Example core models:

- `dim_customer`
- `dim_account`
- `dim_branch`
- `fact_transactions`
- `fact_loan_exposure`

### MART Layer
The mart layer supports business-facing analytics.

Example marts:

- `mart_customer_360`
- `mart_customer_risk_profile`
- `mart_suspicious_transactions`
- `mart_loan_portfolio_risk`
- `mart_regulatory_transaction_summary`

## dbt Capabilities Demonstrated

- `source()` and source freshness definitions
- `ref()`-based model dependencies and lineage
- staging/core/mart separation
- built-in tests: `not_null`, `unique`, `relationships`, `accepted_values`
- custom data tests for banking control checks
- incremental model configuration for large transaction tables
- macros for risk banding and standard audit columns
- documentation-ready YAML model definitions

## Snowflake Capabilities Demonstrated

- Role-based access control design
- Dedicated warehouses for ingestion, transformation, analytics, and risk users
- Database/schema separation for raw, staging, core, marts, and audit layers
- External/internal stage pattern for file ingestion
- Cost controls using auto-suspend, warehouse sizing, and query tagging
- Clustering strategy for large fact tables such as transactions
- Secure access patterns for regulated financial data

## Data Quality and Governance

The project includes data controls that are important in banking environments:

- Primary key uniqueness checks
- Foreign key relationship checks
- Accepted value checks for account status, transaction status, loan status, and risk bands
- Positive amount checks for transactions and loan exposure
- Source freshness checks
- Audit columns and batch identifiers
- dbt lineage and documentation support
- Clear raw-to-mart traceability

## How to Run Locally

### 1. Create a virtual environment

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### 2. Configure Snowflake credentials

Copy `.env.example` to `.env` and provide your Snowflake account values. Do not commit secrets.

```bash
cp .env.example .env
```

### 3. Create Snowflake objects

Run the SQL scripts in this order:

```text
snowflake/01_roles_and_grants.sql
snowflake/02_warehouse_database_schema.sql
snowflake/03_file_formats_and_stages.sql
snowflake/04_cost_and_performance.sql
```

### 4. Load sample data

```bash
python ingestion/load_csv_to_snowflake.py
```

### 5. Run dbt

```bash
cd dbt_project
dbt deps
dbt debug
dbt seed
dbt run
dbt test
dbt docs generate
```

