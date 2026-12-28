```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/chat_dag.py
from airflow import DAG
dag = DAG(dag_id='chat_pipeline', schedule='@daily', catchup=False)
EOF
```
