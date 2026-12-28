```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/auto_dag.py
from airflow import DAG
dag = DAG(dag_id='auto_pipeline', schedule='@daily', catchup=False)
EOF
```
