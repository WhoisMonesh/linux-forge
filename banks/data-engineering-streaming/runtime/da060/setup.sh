#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/map_dag.py
#!/usr/bin/env python3
"""Production module/DAG: map_dag.py (airflow-dag-python-map-airfl / da060)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da060")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA060', schedule='@daily', catchup=False)
EOF
