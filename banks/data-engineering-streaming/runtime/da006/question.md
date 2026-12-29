# [Staging Promotion Blocker] Airflow DAG Python: arch (airflow)

Release automation paused promotion for **Airflow DAG Python: arch (airflow)** (`DA006`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/arch_dag.py`
- **Validation check:** Expects **`arch_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/arch_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
