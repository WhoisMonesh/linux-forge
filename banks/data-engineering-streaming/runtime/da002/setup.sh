#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/adm_dag.py
#!/usr/bin/env python3
"""Production module/DAG: adm_dag.py (airflow-dag-python-adm-airfl / da002)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da002")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA002', schedule='@daily', catchup=False)
EOF
