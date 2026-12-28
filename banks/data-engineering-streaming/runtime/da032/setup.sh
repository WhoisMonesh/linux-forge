#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/etl_dag.py
#!/usr/bin/env python3
"""Production module/DAG: etl_dag.py (airflow-dag-python-etl-airfl / da032)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da032")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA032', schedule='@daily', catchup=False)
EOF
