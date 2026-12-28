```bash
grep -n 'LEGACY_DRIFT_DA242' /opt/data/clickhouse/key.sql
sed -i 's|LEGACY_DRIFT_DA242|key_logs|g' /opt/data/clickhouse/key.sql
cat /opt/data/clickhouse/key.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/key.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
