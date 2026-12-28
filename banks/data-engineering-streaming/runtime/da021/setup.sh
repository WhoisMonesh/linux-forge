#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/ci_dag.py
#!/usr/bin/env python3
"""Production module/DAG: ci_dag.py (airflow-dag-python-ci-airflo / da021)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da021")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA021', schedule='@daily', catchup=False)
EOF
