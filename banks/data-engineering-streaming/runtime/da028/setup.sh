#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/db_dag.py
#!/usr/bin/env python3
"""Production module/DAG: db_dag.py (airflow-dag-python-db-airflo / da028)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da028")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA028', schedule='@daily', catchup=False)
EOF
