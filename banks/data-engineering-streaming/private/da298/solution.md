```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/iam.json
sed -i 's|old_pipeline_dag|cdc-iam|g' /opt/data/debezium/iam.json
cat /opt/data/debezium/iam.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/iam.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
