```bash
grep -n 'LEGACY_DRIFT_DA139' /opt/data/dbt/models/cache.sql
sed -i 's|LEGACY_DRIFT_DA139|raw.cache_events|g' /opt/data/dbt/models/cache.sql
cat /opt/data/dbt/models/cache.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/cache.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
