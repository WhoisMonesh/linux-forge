```bash
grep -n 'LEGACY_DRIFT_DA127' /opt/data/dbt/models/alert.sql
sed -i 's|LEGACY_DRIFT_DA127|raw.alert_events|g' /opt/data/dbt/models/alert.sql
cat /opt/data/dbt/models/alert.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/alert.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
