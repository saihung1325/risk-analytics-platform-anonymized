# Architecture

## Logical Architecture

```text
Source Systems
- Core banking
- Card transactions
- Loan servicing
- Branch master data
- KYC/customer master
        ↓
Ingestion Layer
- Python batch ingestion
- Snowflake stages
- Load audit metadata
        ↓
Snowflake RAW
- Immutable source-aligned tables
- Replayable source data
        ↓
dbt STAGING
- Type casting
- Standardized names
- Basic cleansing
        ↓
dbt CORE
- Conformed dimensions
- Transaction and loan facts
- Enterprise business keys
        ↓
dbt MARTS
- Customer 360
- AML monitoring
- Credit risk analytics
- Regulatory reporting
```

## Design Principles

1. Keep raw data auditable and minimally transformed.
2. Apply business logic in version-controlled dbt models.
3. Use conformed core models before business-specific marts.
4. Treat tests and documentation as part of the data product.
5. Design Snowflake compute separately for ingestion, transformation, and consumption.
