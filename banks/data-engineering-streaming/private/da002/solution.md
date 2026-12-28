```bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/adm_dag.py
from airflow import DAG
dag = DAG(dag_id='adm_pipeline', schedule='@daily', catchup=False)
EOF
```
