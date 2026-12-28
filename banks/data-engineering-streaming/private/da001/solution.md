```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/acct_dag.py
from airflow import DAG
dag = DAG(dag_id='acct_pipeline', schedule='@daily', catchup=False)
EOF
```
