#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/acct_dag.py
#!/usr/bin/env python3
"""Production module/DAG: acct_dag.py (airflow-dag-python-acct-airf / da001)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da001")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA001', schedule='@daily', catchup=False)
EOF
