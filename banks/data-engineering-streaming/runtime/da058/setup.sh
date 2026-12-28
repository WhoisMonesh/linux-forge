#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/log_dag.py
#!/usr/bin/env python3
"""Production module/DAG: log_dag.py (airflow-dag-python-log-airfl / da058)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da058")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA058', schedule='@daily', catchup=False)
EOF
