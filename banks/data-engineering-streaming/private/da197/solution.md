```bash
grep -n 'LEGACY_DRIFT_DA197' /opt/data/clickhouse/bill.sql
sed -i 's|LEGACY_DRIFT_DA197|bill_logs|g' /opt/data/clickhouse/bill.sql
cat /opt/data/clickhouse/bill.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/bill.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA197`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
