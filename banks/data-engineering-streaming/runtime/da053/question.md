# [Staging Promotion Blocker] Airflow DAG Python: ing (airflow)

Release automation paused promotion for **Airflow DAG Python: ing (airflow)** (`DA053`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/ing_dag.py`
- **Validation check:** Expects **`ing_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/ing_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
