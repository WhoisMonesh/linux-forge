```bash
grep -n 'LEGACY_DRIFT_DA309' /opt/data/debezium/mesh.json
sed -i 's|LEGACY_DRIFT_DA309|cdc-mesh|g' /opt/data/debezium/mesh.json
cat /opt/data/debezium/mesh.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/mesh.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
