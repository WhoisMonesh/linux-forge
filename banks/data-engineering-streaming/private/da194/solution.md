```bash
grep -n 'LEGACY_DRIFT_DA194' /opt/data/clickhouse/auto.sql
sed -i 's|LEGACY_DRIFT_DA194|auto_logs|g' /opt/data/clickhouse/auto.sql
cat /opt/data/clickhouse/auto.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/auto.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA194`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
