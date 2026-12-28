#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/fin_dag.py
#!/usr/bin/env python3
"""Production module/DAG: fin_dag.py (airflow-dag-python-fin-airfl / da037)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da037")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA037', schedule='@daily', catchup=False)
EOF
