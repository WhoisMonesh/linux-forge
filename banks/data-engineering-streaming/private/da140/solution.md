```bash
grep -n 'LEGACY_DRIFT_DA140' /opt/data/dbt/models/calc.sql
sed -i 's|LEGACY_DRIFT_DA140|raw.calc_events|g' /opt/data/dbt/models/calc.sql
cat /opt/data/dbt/models/calc.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/calc.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
