```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/cert.json
sed -i 's|old_pipeline_dag|cdc-cert|g' /opt/data/debezium/cert.json
cat /opt/data/debezium/cert.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cert.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
