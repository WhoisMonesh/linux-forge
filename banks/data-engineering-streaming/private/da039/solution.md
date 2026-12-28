```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/flow_dag.py
from airflow import DAG
dag = DAG(dag_id='flow_pipeline', schedule='@daily', catchup=False)
EOF
```
