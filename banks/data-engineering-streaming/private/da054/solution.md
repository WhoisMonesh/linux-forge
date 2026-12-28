```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/inv_dag.py
from airflow import DAG
dag = DAG(dag_id='inv_pipeline', schedule='@daily', catchup=False)
EOF
```
