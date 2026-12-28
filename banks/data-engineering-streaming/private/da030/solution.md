```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/docs_dag.py
from airflow import DAG
dag = DAG(dag_id='docs_pipeline', schedule='@daily', catchup=False)
EOF
```
