#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/flow_dag.py
#!/usr/bin/env python3
"""Production module/DAG: flow_dag.py (airflow-dag-python-flow-airf / da039)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da039")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA039', schedule='@daily', catchup=False)
EOF
