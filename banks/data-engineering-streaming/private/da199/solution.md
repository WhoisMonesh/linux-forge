```bash
grep -n 'LEGACY_DRIFT_DA199' /opt/data/clickhouse/boot.sql
sed -i 's|LEGACY_DRIFT_DA199|boot_logs|g' /opt/data/clickhouse/boot.sql
cat /opt/data/clickhouse/boot.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/boot.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
