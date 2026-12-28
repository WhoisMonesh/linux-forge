```bash
grep -n 'LEGACY_DRIFT_DA213' /opt/data/clickhouse/data.sql
sed -i 's|LEGACY_DRIFT_DA213|data_logs|g' /opt/data/clickhouse/data.sql
cat /opt/data/clickhouse/data.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/data.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
