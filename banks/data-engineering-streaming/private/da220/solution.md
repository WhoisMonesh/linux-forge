```bash
grep -n 'LEGACY_DRIFT_DA220' /opt/data/clickhouse/exp.sql
sed -i 's|LEGACY_DRIFT_DA220|exp_logs|g' /opt/data/clickhouse/exp.sql
cat /opt/data/clickhouse/exp.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/exp.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
