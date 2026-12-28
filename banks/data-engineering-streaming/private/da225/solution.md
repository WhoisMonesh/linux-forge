```bash
grep -n 'LEGACY_DRIFT_DA225' /opt/data/clickhouse/flow.sql
sed -i 's|LEGACY_DRIFT_DA225|flow_logs|g' /opt/data/clickhouse/flow.sql
cat /opt/data/clickhouse/flow.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/flow.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA225`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
