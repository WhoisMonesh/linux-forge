```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cli_dag.py
from airflow import DAG
dag = DAG(dag_id='cli_pipeline', schedule='@daily', catchup=False)
EOF
```
