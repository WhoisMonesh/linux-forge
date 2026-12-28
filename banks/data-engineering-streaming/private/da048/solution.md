```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/hook_dag.py
from airflow import DAG
dag = DAG(dag_id='hook_pipeline', schedule='@daily', catchup=False)
EOF
```
