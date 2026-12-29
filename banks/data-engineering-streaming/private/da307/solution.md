```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/mail.json
sed -i 's|old_pipeline_dag|cdc-mail|g' /opt/data/debezium/mail.json
cat /opt/data/debezium/mail.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/mail.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
