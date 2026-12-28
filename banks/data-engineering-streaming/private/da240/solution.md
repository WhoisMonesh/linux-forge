```bash
grep -n 'LEGACY_DRIFT_DA240' /opt/data/clickhouse/inv.sql
sed -i 's|LEGACY_DRIFT_DA240|inv_logs|g' /opt/data/clickhouse/inv.sql
cat /opt/data/clickhouse/inv.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/inv.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
