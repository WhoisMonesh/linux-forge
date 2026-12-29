# [On-Call Handoff] Airflow DAG Python: docs (airflow)

Previous on-call escalated **Airflow DAG Python: docs (airflow)** (`DA030`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/airflow/dags/docs_dag.py`
- **Goal:** Ensure **`docs_pipeline`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/airflow/dags/docs_dag.py` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
