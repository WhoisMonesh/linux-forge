```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/cli.json
sed -i 's|old_pipeline_dag|cdc-cli|g' /opt/data/debezium/cli.json
cat /opt/data/debezium/cli.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/cli.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
