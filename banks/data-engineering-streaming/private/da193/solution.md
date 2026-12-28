```bash
grep -n 'LEGACY_DRIFT_DA193' /opt/data/clickhouse/auth.sql
sed -i 's|LEGACY_DRIFT_DA193|auth_logs|g' /opt/data/clickhouse/auth.sql
cat /opt/data/clickhouse/auth.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/auth.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
