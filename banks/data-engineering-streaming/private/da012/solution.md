```bash
grep -n 'old_pipeline_dag' /opt/data/airflow/dags/blob_dag.py
sed -i 's|old_pipeline_dag|blob_pipeline|g' /opt/data/airflow/dags/blob_dag.py
head -n 30 /opt/data/airflow/dags/blob_dag.py
```

**Root cause & fix:** The pre-staged file `/opt/data/airflow/dags/blob_dag.py` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
