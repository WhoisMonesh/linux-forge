```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/calc_dag.py
from airflow import DAG
dag = DAG(dag_id='calc_pipeline', schedule='@daily', catchup=False)
EOF
```
