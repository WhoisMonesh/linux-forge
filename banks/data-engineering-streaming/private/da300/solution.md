```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/img.json
sed -i 's|old_pipeline_dag|cdc-img|g' /opt/data/debezium/img.json
cat /opt/data/debezium/img.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/img.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
