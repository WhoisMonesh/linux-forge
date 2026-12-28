#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cli_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cli_dag.py (airflow-dag-python-cli-airfl / da022)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da022")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA022', schedule='@daily', catchup=False)
EOF
