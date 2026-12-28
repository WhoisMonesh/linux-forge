#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/alert_dag.py
#!/usr/bin/env python3
"""Production module/DAG: alert_dag.py (airflow-dag-python-alert-air / da003)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da003")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA003', schedule='@daily', catchup=False)
EOF
