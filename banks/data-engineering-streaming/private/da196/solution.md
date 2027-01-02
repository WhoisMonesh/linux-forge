```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/batch.sql
sed -i 's|legacy_etl_v1_dag|batch_logs|g' /opt/data/clickhouse/batch.sql
cat /opt/data/clickhouse/batch.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/batch.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
