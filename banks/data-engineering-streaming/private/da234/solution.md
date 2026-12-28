```bash
grep -n 'LEGACY_DRIFT_DA234' /opt/data/clickhouse/hook.sql
sed -i 's|LEGACY_DRIFT_DA234|hook_logs|g' /opt/data/clickhouse/hook.sql
cat /opt/data/clickhouse/hook.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/hook.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
