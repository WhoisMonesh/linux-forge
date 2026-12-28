#!/usr/bin/env bash
mkdir -p /opt/data/airflow/dags
cat <<'EOF' > /opt/data/airflow/dags/cart_dag.py
#!/usr/bin/env python3
"""Production module/DAG: cart_dag.py (airflow-dag-python-cart-airf / da017)."""
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(message)s")
LOGGER = logging.getLogger("da017")

from airflow import DAG
dag = DAG(dag_id='LEGACY_DRIFT_DA017', schedule='@daily', catchup=False)
EOF
