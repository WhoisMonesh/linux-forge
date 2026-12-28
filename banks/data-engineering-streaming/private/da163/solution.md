```bash
grep -n 'LEGACY_DRIFT_DA163' /opt/data/dbt/models/flow.sql
sed -i 's|LEGACY_DRIFT_DA163|raw.flow_events|g' /opt/data/dbt/models/flow.sql
cat /opt/data/dbt/models/flow.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/flow.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
