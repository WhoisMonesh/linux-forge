```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/hr_dag.py
from airflow import DAG
dag = DAG(dag_id='hr_pipeline', schedule='@daily', catchup=False)
EOF
```
