```bash
grep -n 'LEGACY_DRIFT_DA159' /opt/data/dbt/models/fed.sql
sed -i 's|LEGACY_DRIFT_DA159|raw.fed_events|g' /opt/data/dbt/models/fed.sql
cat /opt/data/dbt/models/fed.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/fed.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
