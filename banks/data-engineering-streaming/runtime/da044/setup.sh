#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/gql_dag.py
#!/usr/bin/env python3
"""Production module/DAG: gql_dag.py (airflow-dag-python-gql-airfl / da044)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da044")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA044', schedule='@daily', catchup=False)
EOF
