```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/core_dag.py
from airflow import DAG
dag = DAG(dag_id='core_pipeline', schedule='@daily', catchup=False)
EOF
```
