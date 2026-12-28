```bash
grep -n 'LEGACY_DRIFT_DA228' /opt/data/clickhouse/geo.sql
sed -i 's|LEGACY_DRIFT_DA228|geo_logs|g' /opt/data/clickhouse/geo.sql
cat /opt/data/clickhouse/geo.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/geo.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA228`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
