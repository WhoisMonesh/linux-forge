```bash
grep -n 'LEGACY_DRIFT_DA210' /opt/data/clickhouse/core.sql
sed -i 's|LEGACY_DRIFT_DA210|core_logs|g' /opt/data/clickhouse/core.sql
cat /opt/data/clickhouse/core.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/core.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA210`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
