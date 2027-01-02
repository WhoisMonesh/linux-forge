```bash
grep -n 'legacy_etl_v1_dag' /opt/data/dbt/models/grpc.sql
sed -i 's|legacy_etl_v1_dag|raw.grpc_events|g' /opt/data/dbt/models/grpc.sql
cat /opt/data/dbt/models/grpc.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/grpc.sql` contained a drifted/misconfigured value (`legacy_etl_v1_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
