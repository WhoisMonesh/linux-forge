```bash
grep -n 'LEGACY_DRIFT_DA226' /opt/data/clickhouse/form.sql
sed -i 's|LEGACY_DRIFT_DA226|form_logs|g' /opt/data/clickhouse/form.sql
cat /opt/data/clickhouse/form.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/form.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
