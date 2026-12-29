# [Compliance Audit Finding] Airflow DAG Python: iam (airflow)

Internal security & reliability review raised finding **AUD-2254** for **Airflow DAG Python: iam (airflow)**.

- **Evidence path:** `/opt/data/airflow/dags/iam_dag.py`
- **Control requirement:** Configuration must explicitly enforce **`iam_pipeline`**.

**Acceptance Criteria:**
- Audit `/opt/data/airflow/dags/iam_dag.py`, identify the non-compliant entry, and update it in place.
- Preserve comments and sibling directives so the control passes re-audit.
