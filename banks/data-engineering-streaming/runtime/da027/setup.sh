#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/data_dag.py
#!/usr/bin/env python3
"""Production module/DAG: data_dag.py (airflow-dag-python-data-airf / da027)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da027")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA027', schedule='@daily', catchup=False)
EOF
