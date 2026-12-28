```bash
grep -n 'LEGACY_DRIFT_DA189' /opt/data/clickhouse/alert.sql
sed -i 's|LEGACY_DRIFT_DA189|alert_logs|g' /opt/data/clickhouse/alert.sql
cat /opt/data/clickhouse/alert.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/alert.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
