```bash
grep -n 'LEGACY_DRIFT_DA171' /opt/data/dbt/models/ha.sql
sed -i 's|LEGACY_DRIFT_DA171|raw.ha_events|g' /opt/data/dbt/models/ha.sql
cat /opt/data/dbt/models/ha.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/ha.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
