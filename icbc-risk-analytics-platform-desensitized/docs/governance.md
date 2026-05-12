# Governance and Control Design

This project includes controls expected in a regulated banking data platform:

- RBAC separation between engineering, analytics, risk, and audit users
- Raw data preservation for audit and replay
- dbt lineage for transformation traceability
- Model-level and column-level documentation
- Data tests for key constraints and business rules
- Query tags for observability and cost attribution
- Example monitoring queries for failed data controls

Recommended production extensions:

- Dynamic data masking for PII
- Row access policies by region or branch
- Data retention policies
- Enterprise secrets management
- Data contract validation at ingestion
