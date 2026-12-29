```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/core.json
sed -i 's|old_pipeline_dag|cdc-core|g' /opt/data/debezium/core.json
cat /opt/data/debezium/core.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/core.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
