# [Compliance Audit Finding] Airflow DAG Python: auto (airflow)

Internal security & reliability review raised finding **AUD-6292** for **Airflow DAG Python: auto (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/auto_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`auto_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/auto_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
