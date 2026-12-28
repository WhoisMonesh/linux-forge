```bash
grep -n 'LEGACY_DRIFT_DA217' /opt/data/clickhouse/edge.sql
sed -i 's|LEGACY_DRIFT_DA217|edge_logs|g' /opt/data/clickhouse/edge.sql
cat /opt/data/clickhouse/edge.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/edge.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA217`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
