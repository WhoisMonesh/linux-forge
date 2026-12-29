```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/crm.json
sed -i 's|old_pipeline_dag|cdc-crm|g' /opt/data/debezium/crm.json
cat /opt/data/debezium/crm.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/crm.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
