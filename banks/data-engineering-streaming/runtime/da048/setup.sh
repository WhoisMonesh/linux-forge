#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/hook_dag.py
#!/usr/bin/env python3
"""Production module/DAG: hook_dag.py (airflow-dag-python-hook-airf / da048)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da048")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA048', schedule='@daily', catchup=False)
EOF
