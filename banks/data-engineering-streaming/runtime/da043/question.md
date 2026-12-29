# [Staging Promotion Blocker] Airflow DAG Python: git (airflow)

Release automation paused promotion for **Airflow DAG Python: git (airflow)** (`DA043`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/git_dag.py`
- **Validation check:** Expects **`git_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/git_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
