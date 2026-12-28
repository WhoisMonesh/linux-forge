```bash
grep -n 'LEGACY_DRIFT_DA239' /opt/data/clickhouse/ing.sql
sed -i 's|LEGACY_DRIFT_DA239|ing_logs|g' /opt/data/clickhouse/ing.sql
cat /opt/data/clickhouse/ing.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/ing.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
