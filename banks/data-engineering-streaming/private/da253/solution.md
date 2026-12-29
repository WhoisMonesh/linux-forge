```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/app.json
sed -i 's|old_pipeline_dag|cdc-app|g' /opt/data/debezium/app.json
cat /opt/data/debezium/app.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/app.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
