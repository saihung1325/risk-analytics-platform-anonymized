select branch_id, branch_name, city, province, region, {{ audit_columns() }} from {{ ref('stg_branches') }}
