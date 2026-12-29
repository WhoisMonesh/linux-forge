```bash
grep -n 'old_pipeline_dag' /opt/data/clickhouse/gw.sql
sed -i 's|old_pipeline_dag|gw_logs|g' /opt/data/clickhouse/gw.sql
cat /opt/data/clickhouse/gw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/gw.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
