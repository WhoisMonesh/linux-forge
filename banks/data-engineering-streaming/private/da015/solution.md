```bash
grep -n 'LEGACY_DRIFT_DA015' /opt/data/airflow/dags/cache_dag.py
sed -i 's|LEGACY_DRIFT_DA015|cache_pipeline|g' /opt/data/airflow/dags/cache_dag.py
head -n 30 /opt/data/airflow/dags/cache_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/cache_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
