```bash
grep -n 'LEGACY_DRIFT_DA219' /opt/data/clickhouse/evt.sql
sed -i 's|LEGACY_DRIFT_DA219|evt_logs|g' /opt/data/clickhouse/evt.sql
cat /opt/data/clickhouse/evt.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/evt.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA219`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
