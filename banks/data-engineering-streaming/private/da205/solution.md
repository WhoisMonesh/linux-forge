```bash
grep -n 'LEGACY_DRIFT_DA205' /opt/data/clickhouse/cert.sql
sed -i 's|LEGACY_DRIFT_DA205|cert_logs|g' /opt/data/clickhouse/cert.sql
cat /opt/data/clickhouse/cert.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cert.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA205`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
