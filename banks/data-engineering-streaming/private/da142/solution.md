```bash
grep -n 'LEGACY_DRIFT_DA142' /opt/data/dbt/models/cdn.sql
sed -i 's|LEGACY_DRIFT_DA142|raw.cdn_events|g' /opt/data/dbt/models/cdn.sql
cat /opt/data/dbt/models/cdn.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cdn.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
