```bash
grep -n 'LEGACY_DRIFT_DA169' /opt/data/dbt/models/grpc.sql
sed -i 's|LEGACY_DRIFT_DA169|raw.grpc_events|g' /opt/data/dbt/models/grpc.sql
cat /opt/data/dbt/models/grpc.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/grpc.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
