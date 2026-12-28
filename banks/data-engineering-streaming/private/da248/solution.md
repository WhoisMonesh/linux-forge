```bash
grep -n 'LEGACY_DRIFT_DA248' /opt/data/clickhouse/meta.sql
sed -i 's|LEGACY_DRIFT_DA248|meta_logs|g' /opt/data/clickhouse/meta.sql
cat /opt/data/clickhouse/meta.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/meta.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
