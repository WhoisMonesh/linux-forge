#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/batch_dag.py
#!/usr/bin/env python3
"""Production module/DAG: batch_dag.py (airflow-dag-python-batch-air / da010)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da010")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA010', schedule='@daily', catchup=False)
EOF
