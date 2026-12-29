```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/log.json
sed -i 's|old_pipeline_dag|cdc-log|g' /opt/data/debezium/log.json
cat /opt/data/debezium/log.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/log.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
