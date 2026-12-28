```bash
grep -n 'LEGACY_DRIFT_DA003' /opt/data/airflow/dags/alert_dag.py
sed -i 's|LEGACY_DRIFT_DA003|alert_pipeline|g' /opt/data/airflow/dags/alert_dag.py
head -n 30 /opt/data/airflow/dags/alert_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/alert_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
