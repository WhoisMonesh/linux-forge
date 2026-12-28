```bash
grep -n 'LEGACY_DRIFT_DA152' /opt/data/dbt/models/db.sql
sed -i 's|LEGACY_DRIFT_DA152|raw.db_events|g' /opt/data/dbt/models/db.sql
cat /opt/data/dbt/models/db.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/db.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
