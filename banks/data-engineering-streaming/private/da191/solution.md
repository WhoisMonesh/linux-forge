```bash
grep -n 'old_pipeline_dag' /opt/data/clickhouse/app.sql
sed -i 's|old_pipeline_dag|app_logs|g' /opt/data/clickhouse/app.sql
cat /opt/data/clickhouse/app.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/app.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
