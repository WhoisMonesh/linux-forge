# [Post-Deploy Regression] Airflow DAG Python: log (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: log (airflow)** (`DA058`).

- **Host / File:** `/opt/data/airflow/dags/log_dag.py`
- **Expected baseline:** **`log_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/log_dag.py` without replacing the entire file with a stub.
- Restore **`log_pipeline`** and confirm the configuration parses cleanly.
