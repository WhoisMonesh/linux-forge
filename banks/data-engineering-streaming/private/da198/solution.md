```bash
grep -n 'old_pipeline_dag' /opt/data/clickhouse/blob.sql
sed -i 's|old_pipeline_dag|blob_logs|g' /opt/data/clickhouse/blob.sql
cat /opt/data/clickhouse/blob.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/blob.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
