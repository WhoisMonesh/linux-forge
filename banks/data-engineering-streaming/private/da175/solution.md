```bash
grep -n 'LEGACY_DRIFT_DA175' /opt/data/dbt/models/idx.sql
sed -i 's|LEGACY_DRIFT_DA175|raw.idx_events|g' /opt/data/dbt/models/idx.sql
cat /opt/data/dbt/models/idx.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/idx.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
