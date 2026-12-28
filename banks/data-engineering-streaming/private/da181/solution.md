```bash
grep -n 'LEGACY_DRIFT_DA181' /opt/data/dbt/models/kiosk.sql
sed -i 's|LEGACY_DRIFT_DA181|raw.kiosk_events|g' /opt/data/dbt/models/kiosk.sql
cat /opt/data/dbt/models/kiosk.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/kiosk.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
