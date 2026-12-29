```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/acct.json
sed -i 's|old_pipeline_dag|cdc-acct|g' /opt/data/debezium/acct.json
cat /opt/data/debezium/acct.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/acct.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
