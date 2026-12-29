# [Staging Promotion Blocker] Airflow DAG Python: crm (airflow)

Release automation paused promotion for **Airflow DAG Python: crm (airflow)** (`DA025`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/crm_dag.py`
- **Validation check:** Expects **`crm_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/crm_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
