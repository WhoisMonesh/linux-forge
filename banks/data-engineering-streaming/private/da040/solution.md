```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/form_dag.py
from airflow import DAG
dag = DAG(dag_id='form_pipeline', schedule='@daily', catchup=False)
EOF
```
