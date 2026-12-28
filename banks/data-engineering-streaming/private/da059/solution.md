```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/mail_dag.py
from airflow import DAG
dag = DAG(dag_id='mail_pipeline', schedule='@daily', catchup=False)
EOF
```
