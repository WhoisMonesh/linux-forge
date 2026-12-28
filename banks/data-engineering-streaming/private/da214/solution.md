```bash
grep -n 'LEGACY_DRIFT_DA214' /opt/data/clickhouse/db.sql
sed -i 's|LEGACY_DRIFT_DA214|db_logs|g' /opt/data/clickhouse/db.sql
cat /opt/data/clickhouse/db.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/db.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
