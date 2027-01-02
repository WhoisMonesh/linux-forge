```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/fin.sql
sed -i 's|legacy_etl_v1_dag|fin_logs|g' /opt/data/clickhouse/fin.sql
cat /opt/data/clickhouse/fin.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/fin.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
