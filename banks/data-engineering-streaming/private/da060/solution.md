```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/map_dag.py
from airflow import DAG
dag = DAG(dag_id='map_pipeline', schedule='@daily', catchup=False)
EOF
```
