```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/api.json
sed -i 's|old_pipeline_dag|cdc-api|g' /opt/data/debezium/api.json
cat /opt/data/debezium/api.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/api.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
