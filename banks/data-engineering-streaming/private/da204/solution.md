```bash
grep -n 'LEGACY_DRIFT_DA204' /opt/data/clickhouse/cdn.sql
sed -i 's|LEGACY_DRIFT_DA204|cdn_logs|g' /opt/data/clickhouse/cdn.sql
cat /opt/data/clickhouse/cdn.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cdn.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA204`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
