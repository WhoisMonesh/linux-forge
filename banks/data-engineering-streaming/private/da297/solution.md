```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/hr.json
sed -i 's|old_pipeline_dag|cdc-hr|g' /opt/data/debezium/hr.json
cat /opt/data/debezium/hr.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/hr.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
