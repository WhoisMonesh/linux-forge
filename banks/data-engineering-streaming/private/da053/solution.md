```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/ing_dag.py
from airflow import DAG
dag = DAG(dag_id='ing_pipeline', schedule='@daily', catchup=False)
EOF
```
