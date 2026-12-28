```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/evt_dag.py
from airflow import DAG
dag = DAG(dag_id='evt_pipeline', schedule='@daily', catchup=False)
EOF
```
