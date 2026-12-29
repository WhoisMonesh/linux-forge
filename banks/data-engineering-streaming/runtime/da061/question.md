# [SEV-2 Alert] Airflow DAG Python: mesh (airflow)

Automated health checks flagged **Airflow DAG Python: mesh (airflow)** (`DA061`) after a routine config audit.

- **Affected file:** `/opt/data/airflow/dags/mesh_dag.py`
- **Symptom:** Service compliance verification failed because the expected setting **`mesh_pipeline`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/data/airflow/dags/mesh_dag.py` and remediate the faulty directive so **`mesh_pipeline`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
