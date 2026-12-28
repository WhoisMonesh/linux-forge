```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/meta_dag.py
from airflow import DAG
dag = DAG(dag_id='meta_pipeline', schedule='@daily', catchup=False)
EOF
```
