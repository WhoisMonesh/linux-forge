#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/git_dag.py
#!/usr/bin/env python3
"""Production module/DAG: git_dag.py (airflow-dag-python-git-airfl / da043)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da043")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA043', schedule='@daily', catchup=False)
EOF
