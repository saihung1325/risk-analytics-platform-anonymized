select * from {{ ref('fact_loan_exposure') }} where outstanding_amount > principal_amount
