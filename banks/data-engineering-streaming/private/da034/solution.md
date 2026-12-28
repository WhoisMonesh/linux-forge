```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/exp_dag.py
from airflow import DAG
dag = DAG(dag_id='exp_pipeline', schedule='@daily', catchup=False)
EOF
```
