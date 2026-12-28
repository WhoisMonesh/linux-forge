```bash
grep -n 'LEGACY_DRIFT_DA149' /opt/data/dbt/models/crm.sql
sed -i 's|LEGACY_DRIFT_DA149|raw.crm_events|g' /opt/data/dbt/models/crm.sql
cat /opt/data/dbt/models/crm.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/crm.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
