```bash
grep -n 'LEGACY_DRIFT_DA223' /opt/data/clickhouse/fin.sql
sed -i 's|LEGACY_DRIFT_DA223|fin_logs|g' /opt/data/clickhouse/fin.sql
cat /opt/data/clickhouse/fin.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/fin.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA223`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
