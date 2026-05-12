from datetime import datetime
from airflow import DAG
from airflow.operators.bash import BashOperator

with DAG(
    dag_id="banking_risk_analytics_elt",
    start_date=datetime(2026, 1, 1),
    schedule="0 2 * * *",
    catchup=False,
    tags=["snowflake", "dbt", "banking", "risk"],
) as dag:
    load_raw = BashOperator(
        task_id="load_raw_csv_to_snowflake",
        bash_command="python /opt/airflow/dags/repo/ingestion/load_csv_to_snowflake.py",
    )
    dbt_deps = BashOperator(task_id="dbt_deps", bash_command="cd /opt/airflow/dags/repo/dbt_project && dbt deps")
    dbt_run = BashOperator(task_id="dbt_run", bash_command="cd /opt/airflow/dags/repo/dbt_project && dbt run")
    dbt_test = BashOperator(task_id="dbt_test", bash_command="cd /opt/airflow/dags/repo/dbt_project && dbt test")
    dbt_docs = BashOperator(task_id="dbt_docs_generate", bash_command="cd /opt/airflow/dags/repo/dbt_project && dbt docs generate")

    load_raw >> dbt_deps >> dbt_run >> dbt_test >> dbt_docs
