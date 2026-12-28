#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/ing_dag.py
#!/usr/bin/env python3
"""Production module/DAG: ing_dag.py (airflow-dag-python-ing-airfl / da053)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da053")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA053', schedule='@daily', catchup=False)
EOF
