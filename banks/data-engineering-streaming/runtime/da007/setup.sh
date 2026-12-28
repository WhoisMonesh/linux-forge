#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/auth_dag.py
#!/usr/bin/env python3
"""Production module/DAG: auth_dag.py (airflow-dag-python-auth-airf / da007)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da007")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA007', schedule='@daily', catchup=False)
EOF
