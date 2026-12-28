#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/fed_dag.py
#!/usr/bin/env python3
"""Production module/DAG: fed_dag.py (airflow-dag-python-fed-airfl / da035)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da035")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA035', schedule='@daily', catchup=False)
EOF
