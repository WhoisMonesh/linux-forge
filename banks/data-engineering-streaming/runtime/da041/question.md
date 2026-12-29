# [Staging Promotion Blocker] Airflow DAG Python: fw (airflow)

Release automation paused promotion for **Airflow DAG Python: fw (airflow)** (`DA041`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/fw_dag.py`
- **Validation check:** Expects **`fw_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/fw_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
