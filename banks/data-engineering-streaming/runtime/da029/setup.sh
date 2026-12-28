#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/dns_dag.py
#!/usr/bin/env python3
"""Production module/DAG: dns_dag.py (airflow-dag-python-dns-airfl / da029)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da029")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA029', schedule='@daily', catchup=False)
EOF
