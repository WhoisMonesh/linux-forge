```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/flow.json
sed -i 's|old_pipeline_dag|cdc-flow|g' /opt/data/debezium/flow.json
cat /opt/data/debezium/flow.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/flow.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
