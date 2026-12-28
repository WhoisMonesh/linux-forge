```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/fed_dag.py
from airflow import DAG
dag = DAG(dag_id='fed_pipeline', schedule='@daily', catchup=False)
EOF
```
