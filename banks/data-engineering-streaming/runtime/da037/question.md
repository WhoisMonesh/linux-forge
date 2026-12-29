# [Change Request] Airflow DAG Python: fin (airflow)

Production change ticket **CR-1354** requires bringing **`Airflow DAG Python: fin (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/fin_dag.py`
- **Required state:** Must enforce **`fin_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/fin_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
