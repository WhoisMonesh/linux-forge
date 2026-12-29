```bash
grep -n 'old_pipeline_dag' /opt/data/clickhouse/cert.sql
sed -i 's|old_pipeline_dag|cert_logs|g' /opt/data/clickhouse/cert.sql
cat /opt/data/clickhouse/cert.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cert.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
