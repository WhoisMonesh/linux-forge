```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/idx_dag.py
from airflow import DAG
dag = DAG(dag_id='idx_pipeline', schedule='@daily', catchup=False)
EOF
```
