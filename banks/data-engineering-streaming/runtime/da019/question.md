# [Post-Deploy Regression] Airflow DAG Python: cert (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: cert (airflow)** (`DA019`).

- **Host / File:** `/opt/data/airflow/dags/cert_dag.py`
- **Expected baseline:** **`cert_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/cert_dag.py` without replacing the entire file with a stub.
- Restore **`cert_pipeline`** and confirm the configuration parses cleanly.
