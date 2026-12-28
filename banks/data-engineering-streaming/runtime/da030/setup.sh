#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/docs_dag.py
#!/usr/bin/env python3
"""Production module/DAG: docs_dag.py (airflow-dag-python-docs-airf / da030)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da030")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA030', schedule='@daily', catchup=False)
EOF
