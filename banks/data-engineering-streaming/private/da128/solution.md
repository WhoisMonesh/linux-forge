```bash
grep -n 'LEGACY_DRIFT_DA128' /opt/data/dbt/models/api.sql
sed -i 's|LEGACY_DRIFT_DA128|raw.api_events|g' /opt/data/dbt/models/api.sql
cat /opt/data/dbt/models/api.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/api.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
