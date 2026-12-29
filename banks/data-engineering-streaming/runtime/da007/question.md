# [SEV-2 Alert] Airflow DAG Python: auth (airflow)

Automated health checks flagged **Airflow DAG Python: auth (airflow)** (`DA007`) after a routine config audit.

- **Affected file:** `/opt/data/airflow/dags/auth_dag.py`
- **Symptom:** Service compliance verification failed because the expected setting **`auth_pipeline`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/airflow/dags/auth_dag.py` and remediate the faulty directive so **`auth_pipeline`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
