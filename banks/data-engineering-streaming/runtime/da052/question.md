# [Post-Deploy Regression] Airflow DAG Python: img (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: img (airflow)** (`DA052`).

- **Host / File:** `/opt/data/airflow/dags/img_dag.py`
- **Expected baseline:** **`img_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/img_dag.py` without replacing the entire file with a stub.
- Restore **`img_pipeline`** and confirm the configuration parses cleanly.
