# [Change Request] Airflow DAG Python: exp (airflow)

Production change ticket **CR-4335** requires bringing **`Airflow DAG Python: exp (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/exp_dag.py`
- **Required state:** Must enforce **`exp_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/exp_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
