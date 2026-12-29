```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/chat.json
sed -i 's|old_pipeline_dag|cdc-chat|g' /opt/data/debezium/chat.json
cat /opt/data/debezium/chat.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/chat.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
