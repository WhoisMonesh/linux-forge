```bash
grep -n 'LEGACY_DRIFT_DA168' /opt/data/dbt/models/gql.sql
sed -i 's|LEGACY_DRIFT_DA168|raw.gql_events|g' /opt/data/dbt/models/gql.sql
cat /opt/data/dbt/models/gql.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/gql.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
