```bash
grep -n 'LEGACY_DRIFT_DA185' /opt/data/dbt/models/mesh.sql
sed -i 's|LEGACY_DRIFT_DA185|raw.mesh_events|g' /opt/data/dbt/models/mesh.sql
cat /opt/data/dbt/models/mesh.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/mesh.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
