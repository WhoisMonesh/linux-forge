```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/ci.json
sed -i 's|old_pipeline_dag|cdc-ci|g' /opt/data/debezium/ci.json
cat /opt/data/debezium/ci.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/ci.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
