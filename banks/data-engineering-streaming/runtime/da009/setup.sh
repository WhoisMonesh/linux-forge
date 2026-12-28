#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/bak_dag.py
#!/usr/bin/env python3
"""Production module/DAG: bak_dag.py (airflow-dag-python-bak-airfl / da009)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da009")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA009', schedule='@daily', catchup=False)
EOF
