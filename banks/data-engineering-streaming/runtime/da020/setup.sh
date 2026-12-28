#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/chat_dag.py
#!/usr/bin/env python3
"""Production module/DAG: chat_dag.py (airflow-dag-python-chat-airf / da020)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da020")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA020', schedule='@daily', catchup=False)
EOF
