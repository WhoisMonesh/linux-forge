# [Change Request] Airflow DAG Python: geo (airflow)

Production change ticket **CR-1777** requires bringing **`Airflow DAG Python: geo (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/geo_dag.py`
- **Required state:** Must enforce **`geo_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/geo_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
