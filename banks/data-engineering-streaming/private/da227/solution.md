```bash
grep -n 'LEGACY_DRIFT_DA227' /opt/data/clickhouse/fw.sql
sed -i 's|LEGACY_DRIFT_DA227|fw_logs|g' /opt/data/clickhouse/fw.sql
cat /opt/data/clickhouse/fw.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/fw.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA227`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
