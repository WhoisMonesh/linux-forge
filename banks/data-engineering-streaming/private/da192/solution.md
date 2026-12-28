```bash
grep -n 'LEGACY_DRIFT_DA192' /opt/data/clickhouse/arch.sql
sed -i 's|LEGACY_DRIFT_DA192|arch_logs|g' /opt/data/clickhouse/arch.sql
cat /opt/data/clickhouse/arch.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/arch.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
