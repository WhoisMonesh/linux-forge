```bash
grep -n 'old_pipeline_dag' /opt/data/dbt/models/idx.sql
sed -i 's|old_pipeline_dag|raw.idx_events|g' /opt/data/dbt/models/idx.sql
cat /opt/data/dbt/models/idx.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/idx.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
