# [SEV-2 Alert] Airflow DAG Python: data (airflow)

Automated health checks flagged **Airflow DAG Python: data (airflow)** (`DA027`) after a routine config audit.

- **Affected file:** `/opt/data/airflow/dags/data_dag.py`
- **Symptom:** Service compliance verification failed because the expected setting **`data_pipeline`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/airflow/dags/data_dag.py` and remediate the faulty directive so **`data_pipeline`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
