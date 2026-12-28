```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cert_dag.py
from airflow import DAG
dag = DAG(dag_id='cert_pipeline', schedule='@daily', catchup=False)
EOF
```
