```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/ha.json
sed -i 's|old_pipeline_dag|cdc-ha|g' /opt/data/debezium/ha.json
cat /opt/data/debezium/ha.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ha.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
