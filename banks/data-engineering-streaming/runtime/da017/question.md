# [On-Call Handoff] Airflow DAG Python: cart (airflow)

Previous on-call escalated **Airflow DAG Python: cart (airflow)** (`DA017`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/data/airflow/dags/cart_dag.py`
- **Goal:** Ensure **`cart_pipeline`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/data/airflow/dags/cart_dag.py` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
