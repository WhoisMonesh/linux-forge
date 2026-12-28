```bash
grep -n 'LEGACY_DRIFT_DA246' /opt/data/clickhouse/map.sql
sed -i 's|LEGACY_DRIFT_DA246|map_logs|g' /opt/data/clickhouse/map.sql
cat /opt/data/clickhouse/map.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/map.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA246`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
