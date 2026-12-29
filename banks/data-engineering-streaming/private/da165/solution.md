```bash
grep -n 'old_pipeline_dag' /opt/data/dbt/models/fw.sql
sed -i 's|old_pipeline_dag|raw.fw_events|g' /opt/data/dbt/models/fw.sql
cat /opt/data/dbt/models/fw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/fw.sql` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
