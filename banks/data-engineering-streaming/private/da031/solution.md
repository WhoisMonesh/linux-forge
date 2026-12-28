```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/edge_dag.py
from airflow import DAG
dag = DAG(dag_id='edge_pipeline', schedule='@daily', catchup=False)
EOF
```
