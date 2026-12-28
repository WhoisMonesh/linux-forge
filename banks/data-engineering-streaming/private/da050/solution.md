```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/iam_dag.py
from airflow import DAG
dag = DAG(dag_id='iam_pipeline', schedule='@daily', catchup=False)
EOF
```
