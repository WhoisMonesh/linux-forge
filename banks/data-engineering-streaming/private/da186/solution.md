```bash
grep -n 'LEGACY_DRIFT_DA186' /opt/data/dbt/models/meta.sql
sed -i 's|LEGACY_DRIFT_DA186|raw.meta_events|g' /opt/data/dbt/models/meta.sql
cat /opt/data/dbt/models/meta.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/meta.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
