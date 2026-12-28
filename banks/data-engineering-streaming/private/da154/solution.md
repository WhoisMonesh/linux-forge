```bash
grep -n 'LEGACY_DRIFT_DA154' /opt/data/dbt/models/docs.sql
sed -i 's|LEGACY_DRIFT_DA154|raw.docs_events|g' /opt/data/dbt/models/docs.sql
cat /opt/data/dbt/models/docs.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/docs.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
