```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/arch_dag.py
from airflow import DAG
dag = DAG(dag_id='arch_pipeline', schedule='@daily', catchup=False)
EOF
```
