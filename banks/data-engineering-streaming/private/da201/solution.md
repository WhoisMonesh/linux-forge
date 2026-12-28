```bash
grep -n 'LEGACY_DRIFT_DA201' /opt/data/clickhouse/cache.sql
sed -i 's|LEGACY_DRIFT_DA201|cache_logs|g' /opt/data/clickhouse/cache.sql
cat /opt/data/clickhouse/cache.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cache.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA201`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
