#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/crm_dag.py
#!/usr/bin/env python3
"""Production module/DAG: crm_dag.py (airflow-dag-python-crm-airfl / da025)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da025")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA025', schedule='@daily', catchup=False)
EOF
