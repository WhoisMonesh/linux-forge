```bash
grep -n 'LEGACY_DRIFT_DA182' /opt/data/dbt/models/log.sql
sed -i 's|LEGACY_DRIFT_DA182|raw.log_events|g' /opt/data/dbt/models/log.sql
cat /opt/data/dbt/models/log.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/log.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
