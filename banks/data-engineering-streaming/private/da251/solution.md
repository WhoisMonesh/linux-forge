```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/alert.json
sed -i 's|old_pipeline_dag|cdc-alert|g' /opt/data/debezium/alert.json
cat /opt/data/debezium/alert.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/alert.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
