```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cron_dag.py
from airflow import DAG
dag = DAG(dag_id='cron_pipeline', schedule='@daily', catchup=False)
EOF
```
