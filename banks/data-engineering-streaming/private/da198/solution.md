```bash
grep -n 'LEGACY_DRIFT_DA198' /opt/data/clickhouse/blob.sql
sed -i 's|LEGACY_DRIFT_DA198|blob_logs|g' /opt/data/clickhouse/blob.sql
cat /opt/data/clickhouse/blob.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/blob.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA198`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
