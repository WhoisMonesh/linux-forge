```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/file_dag.py
from airflow import DAG
dag = DAG(dag_id='file_pipeline', schedule='@daily', catchup=False)
EOF
```
