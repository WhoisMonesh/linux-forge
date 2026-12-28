```bash
grep -n 'LEGACY_DRIFT_DA170' /opt/data/dbt/models/gw.sql
sed -i 's|LEGACY_DRIFT_DA170|raw.gw_events|g' /opt/data/dbt/models/gw.sql
cat /opt/data/dbt/models/gw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/gw.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
