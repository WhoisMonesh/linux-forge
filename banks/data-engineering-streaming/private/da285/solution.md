```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/fin.json
sed -i 's|old_pipeline_dag|cdc-fin|g' /opt/data/debezium/fin.json
cat /opt/data/debezium/fin.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/fin.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
