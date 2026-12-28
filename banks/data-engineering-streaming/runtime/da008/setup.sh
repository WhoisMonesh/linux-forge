#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/auto_dag.py
#!/usr/bin/env python3
"""Production module/DAG: auto_dag.py (airflow-dag-python-auto-airf / da008)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da008")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA008', schedule='@daily', catchup=False)
EOF
