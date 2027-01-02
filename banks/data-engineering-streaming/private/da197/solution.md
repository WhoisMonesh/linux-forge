```bash
grep -n 'legacy_etl_v1_dag' /opt/data/clickhouse/bill.sql
sed -i 's|legacy_etl_v1_dag|bill_logs|g' /opt/data/clickhouse/bill.sql
cat /opt/data/clickhouse/bill.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/bill.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
