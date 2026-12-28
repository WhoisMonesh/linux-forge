```bash
grep -n 'LEGACY_DRIFT_DA237' /opt/data/clickhouse/idx.sql
sed -i 's|LEGACY_DRIFT_DA237|idx_logs|g' /opt/data/clickhouse/idx.sql
cat /opt/data/clickhouse/idx.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/idx.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA237`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
