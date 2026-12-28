```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/git_dag.py
from airflow import DAG
dag = DAG(dag_id='git_pipeline', schedule='@daily', catchup=False)
EOF
```
