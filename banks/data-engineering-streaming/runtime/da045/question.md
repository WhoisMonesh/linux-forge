# [Staging Promotion Blocker] Airflow DAG Python: grpc (airflow)

Release automation paused promotion for **Airflow DAG Python: grpc (airflow)** (`DA045`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/grpc_dag.py`
- **Validation check:** Expects **`grpc_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/grpc_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
