```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/grpc_dag.py
from airflow import DAG
dag = DAG(dag_id='grpc_pipeline', schedule='@daily', catchup=False)
EOF
```
