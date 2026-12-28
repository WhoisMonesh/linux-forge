```bash
grep -n 'LEGACY_DRIFT_DA042' /opt/data/airflow/dags/geo_dag.py
sed -i 's|LEGACY_DRIFT_DA042|geo_pipeline|g' /opt/data/airflow/dags/geo_dag.py
head -n 30 /opt/data/airflow/dags/geo_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/geo_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
