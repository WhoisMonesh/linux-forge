```bash
grep -n 'LEGACY_DRIFT_DA190' /opt/data/clickhouse/api.sql
sed -i 's|LEGACY_DRIFT_DA190|api_logs|g' /opt/data/clickhouse/api.sql
cat /opt/data/clickhouse/api.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/api.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
