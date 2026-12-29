# [Compliance Audit Finding] Airflow DAG Python: form (airflow)

Internal security & reliability review raised finding **AUD-8663** for **Airflow DAG Python: form (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/form_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`form_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/form_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
