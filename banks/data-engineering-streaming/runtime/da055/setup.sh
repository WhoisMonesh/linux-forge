#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/job_dag.py
#!/usr/bin/env python3
"""Production module/DAG: job_dag.py (airflow-dag-python-job-airfl / da055)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da055")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA055', schedule='@daily', catchup=False)
EOF
