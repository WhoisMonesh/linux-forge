```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/auth_dag.py
from airflow import DAG
dag = DAG(dag_id='auth_pipeline', schedule='@daily', catchup=False)
EOF
```
