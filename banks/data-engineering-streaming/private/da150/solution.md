```bash
grep -n 'LEGACY_DRIFT_DA150' /opt/data/dbt/models/cron.sql
sed -i 's|LEGACY_DRIFT_DA150|raw.cron_events|g' /opt/data/dbt/models/cron.sql
cat /opt/data/dbt/models/cron.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cron.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
