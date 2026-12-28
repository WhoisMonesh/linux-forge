#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/kiosk_dag.py
#!/usr/bin/env python3
"""Production module/DAG: kiosk_dag.py (airflow-dag-python-kiosk-air / da057)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da057")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA057', schedule='@daily', catchup=False)
EOF
