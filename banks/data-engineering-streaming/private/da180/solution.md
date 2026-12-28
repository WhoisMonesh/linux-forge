```bash
grep -n 'LEGACY_DRIFT_DA180' /opt/data/dbt/models/key.sql
sed -i 's|LEGACY_DRIFT_DA180|raw.key_events|g' /opt/data/dbt/models/key.sql
cat /opt/data/dbt/models/key.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/key.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
