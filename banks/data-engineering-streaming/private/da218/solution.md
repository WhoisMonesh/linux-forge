```bash
grep -n 'LEGACY_DRIFT_DA218' /opt/data/clickhouse/etl.sql
sed -i 's|LEGACY_DRIFT_DA218|etl_logs|g' /opt/data/clickhouse/etl.sql
cat /opt/data/clickhouse/etl.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/etl.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA218`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
