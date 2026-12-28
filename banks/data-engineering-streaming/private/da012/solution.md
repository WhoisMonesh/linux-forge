```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/blob_dag.py
from airflow import DAG
dag = DAG(dag_id='blob_pipeline', schedule='@daily', catchup=False)
EOF
```
