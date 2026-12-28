#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/fw_dag.py
#!/usr/bin/env python3
"""Production module/DAG: fw_dag.py (airflow-dag-python-fw-airflo / da041)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da041")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA041', schedule='@daily', catchup=False)
EOF
