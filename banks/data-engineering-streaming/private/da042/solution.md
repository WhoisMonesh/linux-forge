```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/geo_dag.py
from airflow import DAG
dag = DAG(dag_id='geo_pipeline', schedule='@daily', catchup=False)
EOF
```
