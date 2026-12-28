```bash
grep -n 'LEGACY_DRIFT_DA221' /opt/data/clickhouse/fed.sql
sed -i 's|LEGACY_DRIFT_DA221|fed_logs|g' /opt/data/clickhouse/fed.sql
cat /opt/data/clickhouse/fed.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/fed.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
