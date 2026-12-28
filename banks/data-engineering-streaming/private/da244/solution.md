```bash
grep -n 'LEGACY_DRIFT_DA244' /opt/data/clickhouse/log.sql
sed -i 's|LEGACY_DRIFT_DA244|log_logs|g' /opt/data/clickhouse/log.sql
cat /opt/data/clickhouse/log.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/log.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
