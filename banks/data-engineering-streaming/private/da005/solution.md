```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/app_dag.py
from airflow import DAG
dag = DAG(dag_id='app_pipeline', schedule='@daily', catchup=False)
EOF
```
