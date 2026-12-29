# [Staging Promotion Blocker] Airflow DAG Python: gql (airflow)

Release automation paused promotion for **Airflow DAG Python: gql (airflow)** (`DA044`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/data/airflow/dags/gql_dag.py`
- **Validation check:** Expects **`gql_pipeline`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/data/airflow/dags/gql_dag.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
