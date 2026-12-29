```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/auth.json
sed -i 's|old_pipeline_dag|cdc-auth|g' /opt/data/debezium/auth.json
cat /opt/data/debezium/auth.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/auth.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
