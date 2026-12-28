```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/bill_dag.py
from airflow import DAG
dag = DAG(dag_id='bill_pipeline', schedule='@daily', catchup=False)
EOF
```
