# [Post-Deploy Regression] Airflow DAG Python: cdn (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: cdn (airflow)** (`DA018`).

- **Host / File:** `/opt/data/airflow/dags/cdn_dag.py`
- **Expected baseline:** **`cdn_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/cdn_dag.py` without replacing the entire file with a stub.
- Restore **`cdn_pipeline`** and confirm the configuration parses cleanly.
