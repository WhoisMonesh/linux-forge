```bash
grep -n 'LEGACY_DRIFT_DA135' /opt/data/dbt/models/bill.sql
sed -i 's|LEGACY_DRIFT_DA135|raw.bill_events|g' /opt/data/dbt/models/bill.sql
cat /opt/data/dbt/models/bill.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/bill.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
