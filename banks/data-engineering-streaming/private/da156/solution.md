```bash
grep -n 'LEGACY_DRIFT_DA156' /opt/data/dbt/models/etl.sql
sed -i 's|LEGACY_DRIFT_DA156|raw.etl_events|g' /opt/data/dbt/models/etl.sql
cat /opt/data/dbt/models/etl.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/etl.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
