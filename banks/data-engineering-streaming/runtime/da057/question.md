# [Compliance Audit Finding] Airflow DAG Python: kiosk (airflow)

Internal security & reliability review raised finding **AUD-6711** for **Airflow DAG Python: kiosk (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/kiosk_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`kiosk_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/kiosk_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
