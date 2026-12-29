# [Staging Promotion Blocker] Airflow DAG Python: mail (airflow)

Release automation paused promotion for **Airflow DAG Python: mail (airflow)** (`DA059`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/mail_dag.py`
- **Validation check:** Expects **`mail_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/mail_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
