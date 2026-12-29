```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/map.json
sed -i 's|old_pipeline_dag|cdc-map|g' /opt/data/debezium/map.json
cat /opt/data/debezium/map.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/map.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
