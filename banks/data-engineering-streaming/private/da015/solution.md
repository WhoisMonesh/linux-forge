```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cache_dag.py
from airflow import DAG
dag = DAG(dag_id='cache_pipeline', schedule='@daily', catchup=False)
EOF
```
