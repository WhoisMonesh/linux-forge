#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cron_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cron_dag.py (airflow-dag-python-cron-airf / da026)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da026")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA026', schedule='@daily', catchup=False)
EOF
