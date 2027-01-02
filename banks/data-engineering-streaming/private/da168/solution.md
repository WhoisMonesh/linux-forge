```bash
grep -n 'legacy_etl_v1_dag' /opt/data/dbt/models/gql.sql
sed -i 's|legacy_etl_v1_dag|raw.gql_events|g' /opt/data/dbt/models/gql.sql
cat /opt/data/dbt/models/gql.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/gql.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
