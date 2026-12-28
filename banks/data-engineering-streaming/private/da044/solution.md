```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/gql_dag.py
from airflow import DAG
dag = DAG(dag_id='gql_pipeline', schedule='@daily', catchup=False)
EOF
```
