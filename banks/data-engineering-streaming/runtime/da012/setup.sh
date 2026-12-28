#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/blob_dag.py
#!/usr/bin/env python3
"""Production module/DAG: blob_dag.py (airflow-dag-python-blob-airf / da012)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da012")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA012', schedule='@daily', catchup=False)
EOF
