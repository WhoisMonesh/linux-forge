```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/calc.json
sed -i 's|old_pipeline_dag|cdc-calc|g' /opt/data/debezium/calc.json
cat /opt/data/debezium/calc.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/calc.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
