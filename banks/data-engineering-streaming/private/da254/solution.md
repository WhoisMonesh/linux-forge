```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/arch.json
sed -i 's|old_pipeline_dag|cdc-arch|g' /opt/data/debezium/arch.json
cat /opt/data/debezium/arch.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/arch.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
