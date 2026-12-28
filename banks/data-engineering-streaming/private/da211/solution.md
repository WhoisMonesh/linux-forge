```bash
grep -n 'LEGACY_DRIFT_DA211' /opt/data/clickhouse/crm.sql
sed -i 's|LEGACY_DRIFT_DA211|crm_logs|g' /opt/data/clickhouse/crm.sql
cat /opt/data/clickhouse/crm.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/crm.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
