# [Change Request] Airflow DAG Python: cli (airflow)

Production change ticket **CR-4477** requires bringing **`Airflow DAG Python: cli (airflow)`** back into baseline compliance.

- **Target config:** `/opt/data/airflow/dags/cli_dag.py`
- **Required state:** Must enforce **`cli_pipeline`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/data/airflow/dags/cli_dag.py` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
