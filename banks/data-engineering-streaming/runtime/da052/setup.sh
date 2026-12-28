#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/img_dag.py
#!/usr/bin/env python3
"""Production module/DAG: img_dag.py (airflow-dag-python-img-airfl / da052)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da052")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA052', schedule='@daily', catchup=False)
EOF
