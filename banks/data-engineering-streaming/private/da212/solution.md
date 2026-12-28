```bash
grep -n 'LEGACY_DRIFT_DA212' /opt/data/clickhouse/cron.sql
sed -i 's|LEGACY_DRIFT_DA212|cron_logs|g' /opt/data/clickhouse/cron.sql
cat /opt/data/clickhouse/cron.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cron.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
