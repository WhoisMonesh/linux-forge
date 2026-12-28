```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/data_dag.py
from airflow import DAG
dag = DAG(dag_id='data_pipeline', schedule='@daily', catchup=False)
EOF
```
