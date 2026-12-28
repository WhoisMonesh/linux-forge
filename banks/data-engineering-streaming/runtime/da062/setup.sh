#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/meta_dag.py
#!/usr/bin/env python3
"""Production module/DAG: meta_dag.py (airflow-dag-python-meta-airf / da062)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da062")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA062', schedule='@daily', catchup=False)
EOF
