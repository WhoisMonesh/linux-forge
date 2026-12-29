```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/blob.json
sed -i 's|old_pipeline_dag|cdc-blob|g' /opt/data/debezium/blob.json
cat /opt/data/debezium/blob.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/blob.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
