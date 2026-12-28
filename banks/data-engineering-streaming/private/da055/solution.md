```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/job_dag.py
from airflow import DAG
dag = DAG(dag_id='job_pipeline', schedule='@daily', catchup=False)
EOF
```
