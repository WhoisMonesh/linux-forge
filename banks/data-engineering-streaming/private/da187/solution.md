```bash
grep -n 'LEGACY_DRIFT_DA187' /opt/data/clickhouse/acct.sql
sed -i 's|LEGACY_DRIFT_DA187|acct_logs|g' /opt/data/clickhouse/acct.sql
cat /opt/data/clickhouse/acct.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/acct.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
