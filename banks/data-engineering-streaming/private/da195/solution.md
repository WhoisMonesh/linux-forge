```bash
grep -n 'LEGACY_DRIFT_DA195' /opt/data/clickhouse/bak.sql
sed -i 's|LEGACY_DRIFT_DA195|bak_logs|g' /opt/data/clickhouse/bak.sql
cat /opt/data/clickhouse/bak.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/bak.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
