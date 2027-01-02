```bash
grep -n 'legacy_etl_v1_dag' /opt/data/airflow/dags/cache_dag.py
sed -i 's|legacy_etl_v1_dag|cache_pipeline|g' /opt/data/airflow/dags/cache_dag.py
head -n 30 /opt/data/airflow/dags/cache_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/cache_dag.py` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
