#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/core_dag.py
#!/usr/bin/env python3
"""Production module/DAG: core_dag.py (airflow-dag-python-core-airf / da024)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da024")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA024', schedule='@daily', catchup=False)
EOF
