```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/boot_dag.py
from airflow import DAG
dag = DAG(dag_id='boot_pipeline', schedule='@daily', catchup=False)
EOF
```
