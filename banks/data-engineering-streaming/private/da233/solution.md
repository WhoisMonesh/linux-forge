```bash
grep -n 'LEGACY_DRIFT_DA233' /opt/data/clickhouse/ha.sql
sed -i 's|LEGACY_DRIFT_DA233|ha_logs|g' /opt/data/clickhouse/ha.sql
cat /opt/data/clickhouse/ha.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/ha.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
