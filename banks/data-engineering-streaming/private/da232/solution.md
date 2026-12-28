```bash
grep -n 'LEGACY_DRIFT_DA232' /opt/data/clickhouse/gw.sql
sed -i 's|LEGACY_DRIFT_DA232|gw_logs|g' /opt/data/clickhouse/gw.sql
cat /opt/data/clickhouse/gw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/gw.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA232`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
