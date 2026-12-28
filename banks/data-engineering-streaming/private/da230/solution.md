```bash
grep -n 'LEGACY_DRIFT_DA230' /opt/data/clickhouse/gql.sql
sed -i 's|LEGACY_DRIFT_DA230|gql_logs|g' /opt/data/clickhouse/gql.sql
cat /opt/data/clickhouse/gql.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/gql.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA230`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
