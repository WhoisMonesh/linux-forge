```bash
grep -n 'LEGACY_DRIFT_DA164' /opt/data/dbt/models/form.sql
sed -i 's|LEGACY_DRIFT_DA164|raw.form_events|g' /opt/data/dbt/models/form.sql
cat /opt/data/dbt/models/form.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/form.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
