```bash
grep -n 'LEGACY_DRIFT_DA247' /opt/data/clickhouse/mesh.sql
sed -i 's|LEGACY_DRIFT_DA247|mesh_logs|g' /opt/data/clickhouse/mesh.sql
cat /opt/data/clickhouse/mesh.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/mesh.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA247`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
