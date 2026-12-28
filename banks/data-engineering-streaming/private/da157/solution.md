```bash
grep -n 'LEGACY_DRIFT_DA157' /opt/data/dbt/models/evt.sql
sed -i 's|LEGACY_DRIFT_DA157|raw.evt_events|g' /opt/data/dbt/models/evt.sql
cat /opt/data/dbt/models/evt.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/evt.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
