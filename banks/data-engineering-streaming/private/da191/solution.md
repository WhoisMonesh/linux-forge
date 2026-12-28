```bash
grep -n 'LEGACY_DRIFT_DA191' /opt/data/clickhouse/app.sql
sed -i 's|LEGACY_DRIFT_DA191|app_logs|g' /opt/data/clickhouse/app.sql
cat /opt/data/clickhouse/app.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/app.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA191`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
