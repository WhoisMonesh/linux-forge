```bash
grep -n 'LEGACY_DRIFT_DA166' /opt/data/dbt/models/geo.sql
sed -i 's|LEGACY_DRIFT_DA166|raw.geo_events|g' /opt/data/dbt/models/geo.sql
cat /opt/data/dbt/models/geo.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/geo.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
