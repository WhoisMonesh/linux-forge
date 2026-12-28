#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/form_dag.py
#!/usr/bin/env python3
"""Production module/DAG: form_dag.py (airflow-dag-python-form-airf / da040)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da040")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA040', schedule='@daily', catchup=False)
EOF
