```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/ing.json
sed -i 's|old_pipeline_dag|cdc-ing|g' /opt/data/debezium/ing.json
cat /opt/data/debezium/ing.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ing.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
