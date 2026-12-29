# [On-Call Handoff] Airflow DAG Python: bus (airflow)

Previous on-call escalated **Airflow DAG Python: bus (airflow)** (`DA014`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/airflow/dags/bus_dag.py`
- **Goal:** Ensure **`bus_pipeline`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/airflow/dags/bus_dag.py` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
