```bash
grep -n 'LEGACY_DRIFT_DA224' /opt/data/clickhouse/flag.sql
sed -i 's|LEGACY_DRIFT_DA224|flag_logs|g' /opt/data/clickhouse/flag.sql
cat /opt/data/clickhouse/flag.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/flag.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA224`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
