```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/data.json
sed -i 's|old_pipeline_dag|cdc-data|g' /opt/data/debezium/data.json
cat /opt/data/debezium/data.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/data.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
