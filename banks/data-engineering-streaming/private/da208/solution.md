```bash
grep -n 'LEGACY_DRIFT_DA208' /opt/data/clickhouse/cli.sql
sed -i 's|LEGACY_DRIFT_DA208|cli_logs|g' /opt/data/clickhouse/cli.sql
cat /opt/data/clickhouse/cli.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/cli.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
