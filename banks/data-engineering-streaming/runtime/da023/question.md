# [Staging Promotion Blocker] Airflow DAG Python: cms (airflow)

Release automation paused promotion for **Airflow DAG Python: cms (airflow)** (`DA023`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/cms_dag.py`
- **Validation check:** Expects **`cms_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/cms_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
