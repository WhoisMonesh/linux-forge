```bash
grep -n 'LEGACY_DRIFT_DA160' /opt/data/dbt/models/file.sql
sed -i 's|LEGACY_DRIFT_DA160|raw.file_events|g' /opt/data/dbt/models/file.sql
cat /opt/data/dbt/models/file.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/file.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
