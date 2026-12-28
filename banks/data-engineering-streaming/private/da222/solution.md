```bash
grep -n 'LEGACY_DRIFT_DA222' /opt/data/clickhouse/file.sql
sed -i 's|LEGACY_DRIFT_DA222|file_logs|g' /opt/data/clickhouse/file.sql
cat /opt/data/clickhouse/file.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/file.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA222`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
