```bash
grep -n 'LEGACY_DRIFT_DA202' /opt/data/clickhouse/calc.sql
sed -i 's|LEGACY_DRIFT_DA202|calc_logs|g' /opt/data/clickhouse/calc.sql
cat /opt/data/clickhouse/calc.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/calc.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
