# [Post-Deploy Regression] Airflow DAG Python: core (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: core (airflow)** (`DA024`).

- **Host / File:** `/opt/data/airflow/dags/core_dag.py`
- **Expected baseline:** **`core_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/core_dag.py` without replacing the entire file with a stub.
- Restore **`core_pipeline`** and confirm the configuration parses cleanly.
