# [Compliance Audit Finding] Airflow DAG Python: flag (airflow)

Internal security & reliability review raised finding **AUD-9905** for **Airflow DAG Python: flag (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/flag_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`flag_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/flag_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
