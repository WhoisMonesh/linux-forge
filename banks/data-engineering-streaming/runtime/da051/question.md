# [Compliance Audit Finding] Airflow DAG Python: idx (airflow)

Internal security & reliability review raised finding **AUD-7999** for **Airflow DAG Python: idx (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/idx_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`idx_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/idx_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
