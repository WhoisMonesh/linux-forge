```bash
grep -n 'LEGACY_DRIFT_DA138' /opt/data/dbt/models/bus.sql
sed -i 's|LEGACY_DRIFT_DA138|raw.bus_events|g' /opt/data/dbt/models/bus.sql
cat /opt/data/dbt/models/bus.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/bus.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
