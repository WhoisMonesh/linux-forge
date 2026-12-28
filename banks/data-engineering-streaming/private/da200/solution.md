```bash
grep -n 'LEGACY_DRIFT_DA200' /opt/data/clickhouse/bus.sql
sed -i 's|LEGACY_DRIFT_DA200|bus_logs|g' /opt/data/clickhouse/bus.sql
cat /opt/data/clickhouse/bus.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/bus.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA200`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
