```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/dns_dag.py
from airflow import DAG
dag = DAG(dag_id='dns_pipeline', schedule='@daily', catchup=False)
EOF
```
