```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/flag_dag.py
from airflow import DAG
dag = DAG(dag_id='flag_pipeline', schedule='@daily', catchup=False)
EOF
```
