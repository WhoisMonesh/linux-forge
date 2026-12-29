# [Post-Deploy Regression] Airflow DAG Python: cache (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: cache (airflow)** (`DA015`).

- **Host / File:** `/opt/data/airflow/dags/cache_dag.py`
- **Expected baseline:** **`cache_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/cache_dag.py` without replacing the entire file with a stub.
- Restore **`cache_pipeline`** and confirm the configuration parses cleanly.
