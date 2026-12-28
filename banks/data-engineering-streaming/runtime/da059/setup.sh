#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/mail_dag.py
#!/usr/bin/env python3
"""Production module/DAG: mail_dag.py (airflow-dag-python-mail-airf / da059)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da059")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA059', schedule='@daily', catchup=False)
EOF
