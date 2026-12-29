```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/etl.json
sed -i 's|old_pipeline_dag|cdc-etl|g' /opt/data/debezium/etl.json
cat /opt/data/debezium/etl.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/etl.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
