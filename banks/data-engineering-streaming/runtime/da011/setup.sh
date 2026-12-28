#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/bill_dag.py
#!/usr/bin/env python3
"""Production module/DAG: bill_dag.py (airflow-dag-python-bill-airf / da011)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da011")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA011', schedule='@daily', catchup=False)
EOF
