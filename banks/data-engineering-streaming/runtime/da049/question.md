# [Change Request] Airflow DAG Python: hr (airflow)

Production change ticket **CR-6651** requires bringing **`Airflow DAG Python: hr (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/hr_dag.py`
- **Required state:** Must enforce **`hr_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/hr_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
