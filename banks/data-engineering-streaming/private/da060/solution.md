```bash
grep -n 'LEGACY_DRIFT_DA060' /opt/data/airflow/dags/map_dag.py
sed -i 's|LEGACY_DRIFT_DA060|map_pipeline|g' /opt/data/airflow/dags/map_dag.py
head -n 30 /opt/data/airflow/dags/map_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/map_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA060`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
