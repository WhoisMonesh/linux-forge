```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/bak_dag.py
from airflow import DAG
dag = DAG(dag_id='bak_pipeline', schedule='@daily', catchup=False)
EOF
```
