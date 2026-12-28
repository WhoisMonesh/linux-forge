```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/batch_dag.py
from airflow import DAG
dag = DAG(dag_id='batch_pipeline', schedule='@daily', catchup=False)
EOF
```
