```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/mesh.json
sed -i 's|old_pipeline_dag|cdc-mesh|g' /opt/data/debezium/mesh.json
cat /opt/data/debezium/mesh.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/mesh.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
