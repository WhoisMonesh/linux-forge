```bash
grep -n 'LEGACY_DRIFT_DA162' /opt/data/dbt/models/flag.sql
sed -i 's|LEGACY_DRIFT_DA162|raw.flag_events|g' /opt/data/dbt/models/flag.sql
cat /opt/data/dbt/models/flag.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/flag.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
