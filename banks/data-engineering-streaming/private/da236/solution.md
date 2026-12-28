```bash
grep -n 'LEGACY_DRIFT_DA236' /opt/data/clickhouse/iam.sql
sed -i 's|LEGACY_DRIFT_DA236|iam_logs|g' /opt/data/clickhouse/iam.sql
cat /opt/data/clickhouse/iam.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/iam.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
