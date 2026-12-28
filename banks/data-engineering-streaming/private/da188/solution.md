```bash
grep -n 'LEGACY_DRIFT_DA188' /opt/data/clickhouse/adm.sql
sed -i 's|LEGACY_DRIFT_DA188|adm_logs|g' /opt/data/clickhouse/adm.sql
cat /opt/data/clickhouse/adm.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/adm.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA188`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
