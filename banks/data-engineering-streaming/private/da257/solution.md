```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/bak.json
sed -i 's|old_pipeline_dag|cdc-bak|g' /opt/data/debezium/bak.json
cat /opt/data/debezium/bak.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bak.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
