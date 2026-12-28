```bash
grep -n 'LEGACY_DRIFT_DA134' /opt/data/dbt/models/batch.sql
sed -i 's|LEGACY_DRIFT_DA134|raw.batch_events|g' /opt/data/dbt/models/batch.sql
cat /opt/data/dbt/models/batch.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/batch.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
