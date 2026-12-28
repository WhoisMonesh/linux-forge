```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/db_dag.py
from airflow import DAG
dag = DAG(dag_id='db_pipeline', schedule='@daily', catchup=False)
EOF
```
