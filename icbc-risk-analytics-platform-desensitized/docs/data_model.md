# Data Model

## Dimensions

- `dim_customer`: customer profile, KYC segment, risk category, onboarding date
- `dim_account`: account attributes, product type, currency, branch ownership
- `dim_branch`: branch hierarchy, city, province, and region

## Facts

- `fact_transactions`: transaction-level activity with channel, amount, status, and AML indicators
- `fact_loan_exposure`: loan exposure, repayment, overdue days, and loan performance

## Marts

- `mart_customer_360`: consolidated customer-level view
- `mart_customer_risk_profile`: customer risk scoring and segmentation
- `mart_suspicious_transactions`: AML exception monitoring
- `mart_loan_portfolio_risk`: credit risk and overdue exposure
- `mart_regulatory_transaction_summary`: reporting-friendly monthly transaction summary
