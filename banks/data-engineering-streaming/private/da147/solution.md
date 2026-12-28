```bash
grep -n 'LEGACY_DRIFT_DA147' /opt/data/dbt/models/cms.sql
sed -i 's|LEGACY_DRIFT_DA147|raw.cms_events|g' /opt/data/dbt/models/cms.sql
cat /opt/data/dbt/models/cms.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cms.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
