```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/hook.json
sed -i 's|old_pipeline_dag|cdc-hook|g' /opt/data/debezium/hook.json
cat /opt/data/debezium/hook.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/hook.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
