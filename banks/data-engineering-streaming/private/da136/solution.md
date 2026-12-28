```bash
grep -n 'LEGACY_DRIFT_DA136' /opt/data/dbt/models/blob.sql
sed -i 's|LEGACY_DRIFT_DA136|raw.blob_events|g' /opt/data/dbt/models/blob.sql
cat /opt/data/dbt/models/blob.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/blob.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
