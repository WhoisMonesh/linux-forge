```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/key_dag.py
from airflow import DAG
dag = DAG(dag_id='key_pipeline', schedule='@daily', catchup=False)
EOF
```
