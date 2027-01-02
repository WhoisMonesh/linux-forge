```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/core.sql
sed -i 's|legacy_etl_v1_dag|core_logs|g' /opt/data/clickhouse/core.sql
cat /opt/data/clickhouse/core.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/core.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
