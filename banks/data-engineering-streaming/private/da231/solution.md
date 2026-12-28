```bash
grep -n 'LEGACY_DRIFT_DA231' /opt/data/clickhouse/grpc.sql
sed -i 's|LEGACY_DRIFT_DA231|grpc_logs|g' /opt/data/clickhouse/grpc.sql
cat /opt/data/clickhouse/grpc.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/grpc.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA231`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
