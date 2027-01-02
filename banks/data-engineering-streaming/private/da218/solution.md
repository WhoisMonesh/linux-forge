```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/etl.sql
sed -i 's|legacy_etl_v1_dag|etl_logs|g' /opt/data/clickhouse/etl.sql
cat /opt/data/clickhouse/etl.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/etl.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
