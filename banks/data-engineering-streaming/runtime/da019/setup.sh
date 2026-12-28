#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cert_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cert_dag.py (airflow-dag-python-cert-airf / da019)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da019")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA019', schedule='@daily', catchup=False)
EOF
