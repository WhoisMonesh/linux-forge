```bash
grep -n 'LEGACY_DRIFT_DA126' /opt/data/dbt/models/adm.sql
sed -i 's|LEGACY_DRIFT_DA126|raw.adm_events|g' /opt/data/dbt/models/adm.sql
cat /opt/data/dbt/models/adm.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/adm.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
