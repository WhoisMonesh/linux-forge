```bash
grep -n 'legacy_etl_v1_dag' /opt/data/dbt/models/img.sql
sed -i 's|legacy_etl_v1_dag|raw.img_events|g' /opt/data/dbt/models/img.sql
cat /opt/data/dbt/models/img.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/img.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
