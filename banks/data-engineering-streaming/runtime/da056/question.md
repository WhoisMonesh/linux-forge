# [Post-Deploy Regression] Airflow DAG Python: key (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: key (airflow)** (`DA056`).

- **Host / File:** `/opt/data/airflow/dags/key_dag.py`
- **Expected baseline:** **`key_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/key_dag.py` without replacing the entire file with a stub.
- Restore **`key_pipeline`** and confirm the configuration parses cleanly.
