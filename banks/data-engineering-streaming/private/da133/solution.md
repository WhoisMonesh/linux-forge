```bash
grep -n 'LEGACY_DRIFT_DA133' /opt/data/dbt/models/bak.sql
sed -i 's|LEGACY_DRIFT_DA133|raw.bak_events|g' /opt/data/dbt/models/bak.sql
cat /opt/data/dbt/models/bak.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/bak.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
