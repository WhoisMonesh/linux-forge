```bash
grep -n 'LEGACY_DRIFT_DA044' /opt/data/airflow/dags/gql_dag.py
sed -i 's|LEGACY_DRIFT_DA044|gql_pipeline|g' /opt/data/airflow/dags/gql_dag.py
head -n 30 /opt/data/airflow/dags/gql_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/gql_dag.py` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
