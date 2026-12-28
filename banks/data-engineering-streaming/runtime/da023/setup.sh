#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cms_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cms_dag.py (airflow-dag-python-cms-airfl / da023)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da023")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA023', schedule='@daily', catchup=False)
EOF
