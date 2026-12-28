#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/arch_dag.py
#!/usr/bin/env python3
"""Production module/DAG: arch_dag.py (airflow-dag-python-arch-airf / da006)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da006")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA006', schedule='@daily', catchup=False)
EOF
