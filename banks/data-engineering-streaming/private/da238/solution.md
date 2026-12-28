```bash
grep -n 'LEGACY_DRIFT_DA238' /opt/data/clickhouse/img.sql
sed -i 's|LEGACY_DRIFT_DA238|img_logs|g' /opt/data/clickhouse/img.sql
cat /opt/data/clickhouse/img.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/img.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
