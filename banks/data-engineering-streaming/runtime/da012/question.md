# [Staging Promotion Blocker] Airflow DAG Python: blob (airflow)

Release automation paused promotion for **Airflow DAG Python: blob (airflow)** (`DA012`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/blob_dag.py`
- **Validation check:** Expects **`blob_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/blob_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
