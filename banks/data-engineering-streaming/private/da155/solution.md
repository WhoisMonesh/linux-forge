```bash
grep -n 'LEGACY_DRIFT_DA155' /opt/data/dbt/models/edge.sql
sed -i 's|LEGACY_DRIFT_DA155|raw.edge_events|g' /opt/data/dbt/models/edge.sql
cat /opt/data/dbt/models/edge.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/edge.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
