```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/bill.json
sed -i 's|old_pipeline_dag|cdc-bill|g' /opt/data/debezium/bill.json
cat /opt/data/debezium/bill.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/bill.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
