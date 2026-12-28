```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/gw_dag.py
from airflow import DAG
dag = DAG(dag_id='gw_pipeline', schedule='@daily', catchup=False)
EOF
```
