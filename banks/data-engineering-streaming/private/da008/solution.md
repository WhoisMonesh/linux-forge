```bash
grep -n 'LEGACY_DRIFT_DA008' /opt/data/airflow/dags/auto_dag.py
sed -i 's|LEGACY_DRIFT_DA008|auto_pipeline|g' /opt/data/airflow/dags/auto_dag.py
head -n 30 /opt/data/airflow/dags/auto_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/auto_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
