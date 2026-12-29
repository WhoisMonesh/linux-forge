```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/batch.json
sed -i 's|old_pipeline_dag|cdc-batch|g' /opt/data/debezium/batch.json
cat /opt/data/debezium/batch.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/batch.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
