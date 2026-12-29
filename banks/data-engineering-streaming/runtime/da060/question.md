# [Post-Deploy Regression] Airflow DAG Python: map (airflow)

Following the latest release window, canary verification caught a regression on **Airflow DAG Python: map (airflow)** (`DA060`).

- **Host / File:** `/opt/data/airflow/dags/map_dag.py`
- **Expected baseline:** **`map_pipeline`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/data/airflow/dags/map_dag.py` without replacing the entire file with a stub.
- Restore **`map_pipeline`** and confirm the configuration parses cleanly.
