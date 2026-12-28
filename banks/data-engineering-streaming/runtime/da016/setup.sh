#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/calc_dag.py
#!/usr/bin/env python3
"""Production module/DAG: calc_dag.py (airflow-dag-python-calc-airf / da016)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da016")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA016', schedule='@daily', catchup=False)
EOF
