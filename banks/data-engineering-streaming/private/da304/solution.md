```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/key.json
sed -i 's|old_pipeline_dag|cdc-key|g' /opt/data/debezium/key.json
cat /opt/data/debezium/key.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/key.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
