```bash
grep -n 'LEGACY_DRIFT_DA196' /opt/data/clickhouse/batch.sql
sed -i 's|LEGACY_DRIFT_DA196|batch_logs|g' /opt/data/clickhouse/batch.sql
cat /opt/data/clickhouse/batch.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/batch.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
