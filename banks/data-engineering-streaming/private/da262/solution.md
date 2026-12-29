```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/bus.json
sed -i 's|old_pipeline_dag|cdc-bus|g' /opt/data/debezium/bus.json
cat /opt/data/debezium/bus.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bus.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
