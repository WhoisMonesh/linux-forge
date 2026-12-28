```bash
grep -n 'LEGACY_DRIFT_DA151' /opt/data/dbt/models/data.sql
sed -i 's|LEGACY_DRIFT_DA151|raw.data_events|g' /opt/data/dbt/models/data.sql
cat /opt/data/dbt/models/data.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/data.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
