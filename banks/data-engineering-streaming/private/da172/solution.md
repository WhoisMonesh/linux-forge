```bash
grep -n 'LEGACY_DRIFT_DA172' /opt/data/dbt/models/hook.sql
sed -i 's|LEGACY_DRIFT_DA172|raw.hook_events|g' /opt/data/dbt/models/hook.sql
cat /opt/data/dbt/models/hook.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/hook.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
