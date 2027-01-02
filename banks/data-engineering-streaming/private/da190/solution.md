```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/api.sql
sed -i 's|legacy_etl_v1_dag|api_logs|g' /opt/data/clickhouse/api.sql
cat /opt/data/clickhouse/api.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/api.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
