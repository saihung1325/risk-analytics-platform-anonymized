import os
from pathlib import Path
from datetime import datetime
from dotenv import load_dotenv
import snowflake.connector

load_dotenv()

DATA_DIR = Path(__file__).parent / "sample_data"
FILES = {
    "customers.csv": "CUSTOMERS",
    "accounts.csv": "ACCOUNTS",
    "transactions.csv": "TRANSACTIONS",
    "loans.csv": "LOANS",
    "branches.csv": "BRANCHES",
}


def get_connection():
    return snowflake.connector.connect(
        account=os.environ["SNOWFLAKE_ACCOUNT"],
        user=os.environ["SNOWFLAKE_USER"],
        password=os.environ["SNOWFLAKE_PASSWORD"],
        role=os.environ.get("SNOWFLAKE_ROLE", "BANKING_DATA_ENGINEER_ROLE"),
        warehouse=os.environ.get("SNOWFLAKE_WAREHOUSE", "BANKING_INGEST_WH"),
        database=os.environ.get("SNOWFLAKE_DATABASE", "ICBC_BANKING_ANALYTICS"),
        schema=os.environ.get("SNOWFLAKE_SCHEMA", "RAW"),
    )


def load_file(cursor, filename, table_name, batch_id):
    file_path = DATA_DIR / filename
    cursor.execute(f"PUT file://{file_path} @BANKING_RAW_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE")
    cursor.execute(f"TRUNCATE TABLE {table_name}")
    cursor.execute(
        f"""
        COPY INTO {table_name}
        FROM (
            SELECT $1,$2,$3,$4,$5,$6,
                   '{batch_id}', CURRENT_TIMESTAMP()
            FROM @BANKING_RAW_STAGE/{filename}.gz
        )
        FILE_FORMAT = (FORMAT_NAME = CSV_STANDARD_FORMAT)
        ON_ERROR = 'ABORT_STATEMENT'
        """
        if table_name in {"CUSTOMERS", "BRANCHES"}
        else f"""
        COPY INTO {table_name}
        FROM @BANKING_RAW_STAGE/{filename}.gz
        FILE_FORMAT = (FORMAT_NAME = CSV_STANDARD_FORMAT)
        ON_ERROR = 'ABORT_STATEMENT'
        """
    )


def main():
    batch_id = "manual_" + datetime.utcnow().strftime("%Y%m%d%H%M%S")
    with get_connection() as conn:
        with conn.cursor() as cursor:
            cursor.execute("USE DATABASE ICBC_BANKING_ANALYTICS")
            cursor.execute("USE SCHEMA RAW")
            for filename, table_name in FILES.items():
                print(f"Loading {filename} into RAW.{table_name}")
                # In production, use table-specific COPY column lists and audit metadata.
                cursor.execute(f"PUT file://{DATA_DIR / filename} @BANKING_RAW_STAGE AUTO_COMPRESS=TRUE OVERWRITE=TRUE")
                cursor.execute(f"TRUNCATE TABLE RAW.{table_name}")
                cursor.execute(
                    f"COPY INTO RAW.{table_name} FROM @BANKING_RAW_STAGE/{filename}.gz "
                    "FILE_FORMAT = (FORMAT_NAME = CSV_STANDARD_FORMAT) ON_ERROR = 'ABORT_STATEMENT'"
                )
    print(f"Completed batch {batch_id}")


if __name__ == "__main__":
    main()
