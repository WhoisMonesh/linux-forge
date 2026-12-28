#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cache_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cache_dag.py (airflow-dag-python-cache-air / da015)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da015")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA015', schedule='@daily', catchup=False)
EOF
