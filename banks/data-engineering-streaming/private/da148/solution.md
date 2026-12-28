```bash
grep -n 'LEGACY_DRIFT_DA148' /opt/data/dbt/models/core.sql
sed -i 's|LEGACY_DRIFT_DA148|raw.core_events|g' /opt/data/dbt/models/core.sql
cat /opt/data/dbt/models/core.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/core.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
