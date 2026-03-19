from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime, timedelta
from cosmos import DbtTaskGroup, ProjectConfig, ProfileConfig
import snowflake.connector
 

DBT_PROJECT_PATH = "/usr/local/airflow/include/DBT_Capstone/capstone"
DBT_PROFILES_PATH = "/usr/local/airflow/include/DBT_Capstone"
 
def load_raw_data():
    conn = snowflake.connector.connect(
        account='RNB75042',
        user='Sachin',
        password='Sachin@10',
        role='analyticsengineer',
        warehouse='transform_wh',
        database='cap_db',
        schema='raw'
    )
    cursor = conn.cursor()
 
    try:
        cursor.execute("""
            copy into cap_db.raw.nations from @cap_stage 
            pattern = '.*nation.*'
            file_format = (format_name = 'csv_format');
        """)
 
        print("Data loaded successfully into RAW tables.")
    finally:
        cursor.close()
        conn.close()
 
default_args = {
    "owner": "surya",
    "retries": 2,
    "retry_delay": timedelta(minutes=5),
}
 
with DAG(
    dag_id="capstone_pipeline",
    start_date=datetime(2024, 1, 1),
    schedule="@daily",
    catchup=False,
    default_args=default_args,
    tags=["dbt", "snowflake", "capstone"],
) as dag:

    load_raw = PythonOperator(
        task_id="load_raw",
        python_callable=load_raw_data,
    )

    dbt_tasks = DbtTaskGroup(
        group_id="dbt_tasks",
        project_config=ProjectConfig(DBT_PROJECT_PATH),
        profile_config=ProfileConfig(
            profile_name="capstone",
            target_name="dev",
            profiles_yml_filepath=f"{DBT_PROFILES_PATH}/profiles.yml",
        ),
        operator_args={"install_deps": True},

    )

    load_raw >> dbt_tasks