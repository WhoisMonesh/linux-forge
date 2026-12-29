# [Change Request] Airflow DAG Python: ha (airflow)

Production change ticket **CR-6867** requires bringing **`Airflow DAG Python: ha (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/ha_dag.py`
- **Required state:** Must enforce **`ha_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/ha_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
