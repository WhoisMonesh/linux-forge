# [Staging Promotion Blocker] Airflow DAG Python: calc (airflow)

Release automation paused promotion for **Airflow DAG Python: calc (airflow)** (`DA016`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/calc_dag.py`
- **Validation check:** Expects **`calc_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/calc_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
