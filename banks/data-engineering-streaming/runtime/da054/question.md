# [Compliance Audit Finding] Airflow DAG Python: inv (airflow)

Internal security & reliability review raised finding **AUD-3566** for **Airflow DAG Python: inv (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/inv_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`inv_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/inv_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
