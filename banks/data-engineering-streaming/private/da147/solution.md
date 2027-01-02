```bash
grep -n 'legacy_etl_v1_dag' /opt/data/dbt/models/cms.sql
sed -i 's|legacy_etl_v1_dag|raw.cms_events|g' /opt/data/dbt/models/cms.sql
cat /opt/data/dbt/models/cms.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cms.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
