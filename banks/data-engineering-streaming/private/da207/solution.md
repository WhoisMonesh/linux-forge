```bash
grep -n 'LEGACY_DRIFT_DA207' /opt/data/clickhouse/ci.sql
sed -i 's|LEGACY_DRIFT_DA207|ci_logs|g' /opt/data/clickhouse/ci.sql
cat /opt/data/clickhouse/ci.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/ci.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA207`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
