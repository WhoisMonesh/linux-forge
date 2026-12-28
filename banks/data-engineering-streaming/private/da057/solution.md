```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/kiosk_dag.py
from airflow import DAG
dag = DAG(dag_id='kiosk_pipeline', schedule='@daily', catchup=False)
EOF
```
