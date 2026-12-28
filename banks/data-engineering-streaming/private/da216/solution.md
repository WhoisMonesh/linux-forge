```bash
grep -n 'LEGACY_DRIFT_DA216' /opt/data/clickhouse/docs.sql
sed -i 's|LEGACY_DRIFT_DA216|docs_logs|g' /opt/data/clickhouse/docs.sql
cat /opt/data/clickhouse/docs.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/docs.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA216`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
