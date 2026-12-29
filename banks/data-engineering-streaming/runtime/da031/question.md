# [Change Request] Airflow DAG Python: edge (airflow)

Production change ticket **CR-1523** requires bringing **`Airflow DAG Python: edge (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/edge_dag.py`
- **Required state:** Must enforce **`edge_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/edge_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
