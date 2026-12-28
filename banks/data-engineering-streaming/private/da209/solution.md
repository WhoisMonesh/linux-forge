```bash
grep -n 'LEGACY_DRIFT_DA209' /opt/data/clickhouse/cms.sql
sed -i 's|LEGACY_DRIFT_DA209|cms_logs|g' /opt/data/clickhouse/cms.sql
cat /opt/data/clickhouse/cms.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cms.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
