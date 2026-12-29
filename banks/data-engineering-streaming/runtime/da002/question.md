# [Change Request] Airflow DAG Python: adm (airflow)

Production change ticket **CR-1286** requires bringing **`Airflow DAG Python: adm (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/adm_dag.py`
- **Required state:** Must enforce **`adm_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/adm_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
