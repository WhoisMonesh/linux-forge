```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/alert_dag.py
from airflow import DAG
dag = DAG(dag_id='alert_pipeline', schedule='@daily', catchup=False)
EOF
```
