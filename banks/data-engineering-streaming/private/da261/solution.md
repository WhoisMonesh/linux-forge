```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/boot.json
sed -i 's|old_pipeline_dag|cdc-boot|g' /opt/data/debezium/boot.json
cat /opt/data/debezium/boot.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/boot.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
