# [SEV-2 Alert] Airflow DAG Python: app (airflow)

Automated health checks flagged **Airflow DAG Python: app (airflow)** (`DA005`) after a routine config audit.

- **Affected file:** `/opt/data/airflow/dags/app_dag.py`
- **Symptom:** Service compliance verification failed because the expected setting **`app_pipeline`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/airflow/dags/app_dag.py` and remediate the faulty directive so **`app_pipeline`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
