#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/edge_dag.py
#!/usr/bin/env python3
"""Production module/DAG: edge_dag.py (airflow-dag-python-edge-airf / da031)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da031")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA031', schedule='@daily', catchup=False)
EOF
