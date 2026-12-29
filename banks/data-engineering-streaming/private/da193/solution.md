```bash
grep -n 'old_pipeline_dag' /opt/data/clickhouse/auth.sql
sed -i 's|old_pipeline_dag|auth_logs|g' /opt/data/clickhouse/auth.sql
cat /opt/data/clickhouse/auth.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/auth.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
