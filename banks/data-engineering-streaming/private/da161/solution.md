```bash
grep -n 'LEGACY_DRIFT_DA161' /opt/data/dbt/models/fin.sql
sed -i 's|LEGACY_DRIFT_DA161|raw.fin_events|g' /opt/data/dbt/models/fin.sql
cat /opt/data/dbt/models/fin.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/fin.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
