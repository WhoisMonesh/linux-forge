```bash
grep -n 'LEGACY_DRIFT_DA129' /opt/data/dbt/models/app.sql
sed -i 's|LEGACY_DRIFT_DA129|raw.app_events|g' /opt/data/dbt/models/app.sql
cat /opt/data/dbt/models/app.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/app.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
